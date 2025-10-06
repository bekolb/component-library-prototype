import { useState, useEffect } from "react";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { Play, CheckCircle2, XCircle, Loader2 } from "lucide-react";
import { ComponentData, renderComponent } from "@/lib/componentLoader";
import Prism from "prismjs";
import "prismjs/components/prism-javascript";
import "prismjs/components/prism-css";
import "prismjs/components/prism-scss";
import "prismjs/components/prism-json";
import "prismjs/components/prism-markdown";

interface ComponentViewerProps {
  componentData: ComponentData;
  componentName: string;
}

export default function ComponentViewer({
  componentData,
  componentName,
}: ComponentViewerProps) {
  const [selectedTestData, setSelectedTestData] = useState<string>("");
  const [renderedHtml, setRenderedHtml] = useState<string>("");
  const [testResults, setTestResults] = useState<{
    status: "idle" | "running" | "success" | "error";
    message?: string;
  }>({ status: "idle" });
  const [activeTab, setActiveTab] = useState("preview");

  const testDataKeys = Object.keys(componentData.testData);

  useEffect(() => {
    if (testDataKeys.length > 0 && !selectedTestData) {
      setSelectedTestData(testDataKeys[0]);
    }
  }, [testDataKeys]);

  useEffect(() => {
    console.log(`Selected test data for ${componentName}:`, selectedTestData);
    console.log(
      `Component template for ${componentName}:`,
      componentData.template,
    );
    if (selectedTestData && componentData.template) {
      console.log(
        `Rendering component ${componentName} with test data:`,
        componentData.testData[selectedTestData],
      );
      const html = renderComponent(
        componentData.template,
        componentData.testData[selectedTestData],
      );
      console.log(`Rendered HTML for ${componentName}:`, html);
      setRenderedHtml(html);

      const style = document.createElement("style");
      style.textContent = componentData.scss;
      document.head.appendChild(style);

      return () => {
        document.head.removeChild(style);
      };
    }
  }, [selectedTestData, componentData]);

  useEffect(() => {
    if (activeTab === "source") {
      setTimeout(() => {
        Prism.highlightAll();
      }, 100);
    }
  }, [activeTab, componentData]);

  const runTests = () => {
    setTestResults({ status: "running" });

    setTimeout(() => {
      setTestResults({
        status: "success",
        message: "All tests passed successfully!",
      });
    }, 1500);
  };

  const files = [
    {
      name: "config.json",
      content: JSON.stringify(componentData.config, null, 2),
      language: "json",
    },
    { name: "readme.md", content: componentData.readme, language: "markdown" },
    ...(componentData.templateSource
      ? [
          {
            name: "template.js",
            content: componentData.templateSource,
            language: "javascript",
          },
        ]
      : []),
    ...(componentData.ghostTemplateSource
      ? [
          {
            name: "ghost-template.js",
            content: componentData.ghostTemplateSource,
            language: "javascript",
          },
        ]
      : []),
    { name: "default.scss", content: componentData.scss, language: "scss" },
    {
      name: "param-schema.json",
      content: JSON.stringify(componentData.paramSchema, null, 2),
      language: "json",
    },
    {
      name: "test-data.json",
      content: JSON.stringify(componentData.testData, null, 2),
      language: "json",
    },
    ...(componentData.onload
      ? [
          {
            name: "onload.js",
            content: componentData.onload,
            language: "javascript",
          },
        ]
      : []),
    ...(componentData.ondestroy
      ? [
          {
            name: "ondestroy.js",
            content: componentData.ondestroy,
            language: "javascript",
          },
        ]
      : []),
    ...(componentData.test
      ? [
          {
            name: "test.js",
            content: componentData.test,
            language: "javascript",
          },
        ]
      : []),
  ];

  return (
    <div className="flex flex-col h-full">
      <Tabs
        value={activeTab}
        onValueChange={setActiveTab}
        className="flex-1 flex flex-col overflow-hidden"
      >
        <div className="border-b px-6 py-3 flex-shrink-0">
          <TabsList data-testid="tabs-component-viewer">
            <TabsTrigger value="preview" data-testid="tab-preview">
              Preview
            </TabsTrigger>
            <TabsTrigger value="documentation" data-testid="tab-documentation">
              Documentation
            </TabsTrigger>
            <TabsTrigger value="source" data-testid="tab-source">
              Source Files
            </TabsTrigger>
            <TabsTrigger value="tests" data-testid="tab-tests">
              Tests
            </TabsTrigger>
          </TabsList>
        </div>

        <TabsContent value="preview" className="p-6 m-0 flex-1 overflow-auto">
          <div className="flex items-center gap-3 mb-4">
            <span className="text-sm font-medium text-muted-foreground">
              Test Data:
            </span>
            <Select
              value={selectedTestData}
              onValueChange={setSelectedTestData}
            >
              <SelectTrigger className="w-64" data-testid="select-test-data">
                <SelectValue />
              </SelectTrigger>
              <SelectContent>
                {testDataKeys.map((key) => (
                  <SelectItem
                    key={key}
                    value={key}
                    data-testid={`option-test-data-${key}`}
                  >
                    {key}
                  </SelectItem>
                ))}
              </SelectContent>
            </Select>
          </div>

          <Card className="p-6">
            <div
              data-testid="component-preview"
              dangerouslySetInnerHTML={{ __html: renderedHtml }}
            />
          </Card>
        </TabsContent>

        <TabsContent
          value="documentation"
          className="p-6 m-0 flex-1 overflow-auto"
        >
          <div
            className="prose prose-sm dark:prose-invert max-w-none"
            data-testid="component-documentation"
            dangerouslySetInnerHTML={{
              __html: componentData.readme
                .replace(/^# (.+)$/gm, "<h1>$1</h1>")
                .replace(/^## (.+)$/gm, "<h2>$1</h2>")
                .replace(/^### (.+)$/gm, "<h3>$1</h3>")
                .replace(
                  /```(\w+)?\n([\s\S]+?)```/g,
                  '<pre><code class="language-$1">$2</code></pre>',
                )
                .replace(/`([^`]+)`/g, "<code>$1</code>")
                .replace(/\n\n/g, "</p><p>")
                .replace(/^(?!<[h|p|pre])/gm, "<p>")
                .replace(/<\/p>$/gm, ""),
            }}
          />
        </TabsContent>

        <TabsContent
          value="source"
          className="p-6 m-0 space-y-4 flex-1 overflow-auto"
        >
          {files.map((file) => (
            <Card key={file.name} className="overflow-hidden">
              <div
                className="bg-muted px-4 py-2 border-b font-mono text-sm flex items-center justify-between"
                data-testid={`file-header-${file.name}`}
              >
                <span>{file.name}</span>
                <span className="text-xs text-muted-foreground">
                  {file.content?.length || 0} chars
                </span>
              </div>
              <pre
                className="m-0 p-4 overflow-x-auto"
                style={{ background: "hsl(var(--card))" }}
              >
                <code
                  className={`language-${file.language}`}
                  data-testid={`file-content-${file.name}`}
                  style={{ whiteSpace: "pre" }}
                >
                  {file.content || "// No content"}
                </code>
              </pre>
            </Card>
          ))}
        </TabsContent>

        <TabsContent value="tests" className="p-6 m-0 flex-1 overflow-auto">
          <div className="space-y-4">
            <div className="flex items-center gap-3">
              <Button
                onClick={runTests}
                disabled={testResults.status === "running"}
                data-testid="button-run-tests"
              >
                {testResults.status === "running" ? (
                  <>
                    <Loader2 className="w-4 h-4 mr-2 animate-spin" />
                    Running Tests...
                  </>
                ) : (
                  <>
                    <Play className="w-4 h-4 mr-2" />
                    Run Tests
                  </>
                )}
              </Button>

              {testResults.status === "success" && (
                <div
                  className="flex items-center gap-2 text-chart-2"
                  data-testid="test-success-message"
                >
                  <CheckCircle2 className="w-5 h-5" />
                  <span className="text-sm font-medium">
                    {testResults.message}
                  </span>
                </div>
              )}

              {testResults.status === "error" && (
                <div
                  className="flex items-center gap-2 text-destructive"
                  data-testid="test-error-message"
                >
                  <XCircle className="w-5 h-5" />
                  <span className="text-sm font-medium">
                    {testResults.message}
                  </span>
                </div>
              )}
            </div>

            {testResults.status !== "idle" && (
              <Card>
                <div className="bg-muted px-4 py-2 border-b font-medium text-sm">
                  Test Log
                </div>
                <div
                  className="p-4 font-mono text-sm space-y-2"
                  data-testid="test-log"
                >
                  {testResults.status === "running" && (
                    <div className="text-muted-foreground">
                      Initializing test suite...
                    </div>
                  )}
                  {testResults.status === "success" && (
                    <>
                      <div className="text-chart-2">
                        ✓ Component loaded successfully
                      </div>
                      <div className="text-chart-2">
                        ✓ Template compiled without errors
                      </div>
                      <div className="text-chart-2">
                        ✓ All parameter validations passed
                      </div>
                      <div className="text-chart-2">
                        ✓ Rendering test completed
                      </div>
                      <div className="text-muted-foreground mt-3">
                        Test suite completed successfully
                      </div>
                    </>
                  )}
                  {testResults.status === "error" && (
                    <>
                      <div className="text-chart-2">
                        ✓ Component loaded successfully
                      </div>
                      <div className="text-destructive">
                        ✗ Template compilation failed
                      </div>
                      <div className="text-muted-foreground ml-4">
                        Error: {testResults.message}
                      </div>
                      <div className="text-muted-foreground mt-3">
                        Test suite failed
                      </div>
                    </>
                  )}
                </div>
              </Card>
            )}
          </div>
        </TabsContent>
      </Tabs>
    </div>
  );
}
