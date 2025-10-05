import { Folder, FileCode, ChevronRight } from 'lucide-react';
import { ComponentManifest } from '@/lib/componentLoader';
import { Button } from '@/components/ui/button';
import { ScrollArea } from '@/components/ui/scroll-area';

interface ComponentListProps {
  components: ComponentManifest[];
  selectedComponent: string | null;
  onSelect: (id: string) => void;
}

export default function ComponentList({ components, selectedComponent, onSelect }: ComponentListProps) {
  return (
    <ScrollArea className="h-full">
      <div className="p-4">
        <h2 className="text-sm font-semibold text-muted-foreground mb-3 px-2">COMPONENTS</h2>
        <div className="space-y-1">
          {components.map((component) => (
            <Button
              key={component.id}
              variant={selectedComponent === component.id ? 'secondary' : 'ghost'}
              className="w-full justify-start gap-2 hover-elevate active-elevate-2"
              onClick={() => onSelect(component.id)}
              data-testid={`button-component-${component.id}`}
            >
              <FileCode className="w-4 h-4 shrink-0" />
              <span className="flex-1 text-left truncate">{component.name}</span>
              {selectedComponent === component.id && <ChevronRight className="w-4 h-4 shrink-0" />}
            </Button>
          ))}
        </div>

        <div className="mt-8 mb-3 px-2">
          <h2 className="text-sm font-semibold text-muted-foreground">LIBRARIES</h2>
        </div>
        <div className="px-2">
          <p className="text-sm text-muted-foreground">No libraries added yet</p>
        </div>
      </div>
    </ScrollArea>
  );
}
