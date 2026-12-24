import { LucideIcon } from "lucide-react";

interface StatCardProps {
  title: string;
  value: string | number;
  icon: LucideIcon;
  trend?: string;
  color?: string;
}

export default function StatCard({
  title,
  value,
  icon: Icon,
  trend,
  color = "text-primary",
}: StatCardProps) {
  return (
    <div className="bg-card rounded-2xl border border-border p-6 shadow-sm hover:shadow-md transition-shadow duration-200 group">
      <div className="flex items-start justify-between">
        <div className="space-y-2">
          <p className="text-sm text-muted font-medium">{title}</p>
          <p className="text-3xl font-bold text-navy tracking-tight">
            {value}
          </p>
          {trend && (
            <p className="text-xs text-approved font-medium">{trend}</p>
          )}
        </div>
        <div
          className={`p-3 rounded-xl bg-primary/8 group-hover:bg-primary/14 transition-colors duration-200`}
        >
          <Icon className={`w-6 h-6 ${color}`} />
        </div>
      </div>
    </div>
  );
}
