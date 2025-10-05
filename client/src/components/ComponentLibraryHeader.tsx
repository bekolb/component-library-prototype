import { Package, Github } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { ModeToggle } from './mode-toggle';

export default function ComponentLibraryHeader() {
  return (
    <header className="border-b bg-background sticky top-0 z-10">
      <div className="flex items-center justify-between px-6 py-3">
        <div className="flex items-center gap-3">
          <Package className="w-6 h-6 text-primary" />
          <div>
            <h1 className="text-lg font-semibold" data-testid="text-app-title">Component Library</h1>
            <p className="text-xs text-muted-foreground">v1.0.0</p>
          </div>
        </div>

        <div className="flex items-center gap-2">
          <Button variant="ghost" size="icon" data-testid="button-github">
            <Github className="w-5 h-5" />
          </Button>
          <ModeToggle />
        </div>
      </div>
    </header>
  );
}
