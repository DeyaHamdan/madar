interface DetailCardProps {
  title: string;
  children: React.ReactNode;
  className?: string;
}

export default function DetailCard({
  title,
  children,
  className = "",
}: DetailCardProps) {
  return (
    <div
      className={`bg-card rounded-2xl border border-border p-6 shadow-sm ${className}`}
    >
      <h3 className="text-sm font-semibold text-muted uppercase tracking-wider mb-4">
        {title}
      </h3>
      {children}
    </div>
  );
}
