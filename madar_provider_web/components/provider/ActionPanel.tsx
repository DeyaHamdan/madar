"use client";

import { useToast } from "./ToastProvider";
import {
  CheckCircle,
  XCircle,
  Send,
  Cpu,
  UserCheck,
} from "lucide-react";

interface ActionPanelProps {
  requestId: string;
}

export default function ActionPanel({ requestId }: ActionPanelProps) {
  const { showToast } = useToast();

  const actions = [
    {
      label: "Accept Request",
      icon: CheckCircle,
      color: "bg-approved hover:bg-green-600",
      onClick: () =>
        showToast(`Request #${requestId} accepted successfully`, "success"),
    },
    {
      label: "Reject Request",
      icon: XCircle,
      color: "bg-rejected hover:bg-red-600",
      onClick: () =>
        showToast(`Request #${requestId} has been rejected`, "error"),
    },
    {
      label: "Send Quote",
      icon: Send,
      color: "bg-primary hover:bg-primary-dark",
      onClick: () =>
        showToast(`Quote sent for request #${requestId}`, "info"),
    },
    {
      label: "Assign Drone",
      icon: Cpu,
      color: "bg-navy hover:bg-navy-light",
      onClick: () =>
        showToast(`Drone assigned to request #${requestId}`, "info"),
    },
    {
      label: "Assign Pilot",
      icon: UserCheck,
      color: "bg-inprogress hover:bg-purple-600",
      onClick: () =>
        showToast(`Pilot assigned to request #${requestId}`, "info"),
    },
  ];

  return (
    <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
      <h3 className="text-sm font-semibold text-muted uppercase tracking-wider mb-4">
        Provider Actions
      </h3>
      <div className="grid grid-cols-2 gap-3">
        {actions.map((action) => (
          <button
            key={action.label}
            onClick={action.onClick}
            className={`flex items-center gap-2 px-4 py-3 rounded-xl text-white text-sm font-medium transition-all duration-200 cursor-pointer shadow-sm hover:shadow-md ${action.color}`}
          >
            <action.icon className="w-4 h-4" />
            {action.label}
          </button>
        ))}
      </div>
    </div>
  );
}
