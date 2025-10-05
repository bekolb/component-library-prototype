import ComponentList from '../ComponentList';

export default function ComponentListExample() {
  const mockComponents = [
    { id: 'label', name: 'Label', path: 'components/label', description: 'A simple text label component' },
    { id: 'teaser', name: 'Teaser', path: 'components/teaser', description: 'A teaser card component' },
    { id: 'list-view', name: 'ListView', path: 'components/list-view', description: 'A flexible list view component' },
    { id: 'container', name: 'Container', path: 'components/container', description: 'A flexible container component' },
  ];

  return (
    <div className="h-96 border rounded-md">
      <ComponentList
        components={mockComponents}
        selectedComponent="teaser"
        onSelect={(id) => console.log('Selected:', id)}
      />
    </div>
  );
}
