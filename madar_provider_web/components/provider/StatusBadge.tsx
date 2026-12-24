import { RequestStatus } from "@/lib/mock-data";

const statusStyles: Record<RequestStatus, string> = {
  Pending: "bg-pending-bg text-yellow-700 border-yellow-300",
  Approved: "bg-approved-bg text-green-700 border-green-300",
  Rejected: "bg-rejected-bg text-red-700 border-red-300",
  "In Progress": "bg-inprogress-bg text-purple-700 border-purple-300",
  Completed: "bg-completed-bg text-slate-600 border-slate-300",
};

export default function StatusBadge({ status }: { status: RequestStatus }) {
  return (
    <span
      className={`inline-flex items-center px-3 py-1 rounded-full text-xs font-semibold border ${statusStyles[status]}`}
    >
      {status}
    </span>
  );
}
