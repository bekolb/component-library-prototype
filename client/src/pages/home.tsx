import { useState, useEffect } from 'react';
import { useQuery } from '@tanstack/react-query';
import ComponentLibraryHeader from '@/components/ComponentLibraryHeader';
import ComponentList from '@/components/ComponentList';
import ComponentViewer from '@/components/ComponentViewer';
import { loadManifest, loadComponent, ComponentManifest } from '@/lib/componentLoader';
import { Loader2 } from 'lucide-react';

export default function Home() {
  const [selectedComponent, setSelectedComponent] = useState<string | null>(null);

  const { data: manifest, isLoading: manifestLoading } = useQuery({
    queryKey: ['/manifest.json'],
    queryFn: loadManifest,
  });

  const { data: componentData, isLoading: componentLoading } = useQuery({
    queryKey: ['/component', selectedComponent],
    queryFn: () => {
      const component = manifest.components.find((c: ComponentManifest) => c.id === selectedComponent);
      return loadComponent(component.path);
    },
    enabled: !!selectedComponent && !!manifest,
  });

  useEffect(() => {
    if (manifest?.components?.length > 0 && !selectedComponent) {
      setSelectedComponent(manifest.components[0].id);
    }
  }, [manifest, selectedComponent]);

  if (manifestLoading) {
    return (
      <div className="h-screen flex items-center justify-center">
        <Loader2 className="w-8 h-8 animate-spin text-primary" />
      </div>
    );
  }

  const selectedComponentInfo = manifest?.components?.find((c: ComponentManifest) => c.id === selectedComponent);

  return (
    <div className="h-screen flex flex-col">
      <ComponentLibraryHeader />
      
      <div className="flex-1 flex overflow-hidden">
        <aside className="w-64 border-r bg-sidebar shrink-0">
          <ComponentList
            components={manifest?.components || []}
            selectedComponent={selectedComponent}
            onSelect={setSelectedComponent}
          />
        </aside>

        <main className="flex-1 flex flex-col overflow-hidden">
          {componentLoading ? (
            <div className="flex-1 flex items-center justify-center">
              <Loader2 className="w-8 h-8 animate-spin text-primary" />
            </div>
          ) : componentData && selectedComponentInfo ? (
            <ComponentViewer 
              componentData={componentData}
              componentName={selectedComponentInfo.name}
            />
          ) : (
            <div className="flex-1 flex items-center justify-center text-muted-foreground">
              Select a component to view
            </div>
          )}
        </main>
      </div>
    </div>
  );
}
