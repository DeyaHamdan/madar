"use client";

import Link from "next/link";
import { ServiceRequest } from "@/lib/mock-data";
import StatusBadge from "./StatusBadge";
import { Eye } from "lucide-react";

interface RequestsTableProps {
  requests: ServiceRequest[];
  compact?: boolean;
}

export default function RequestsTable({
  requests,
  compact = false,
}: RequestsTableProps) {
  return (
    <div className="overflow-x-auto">
      <table className="w-full text-left">
        <thead>
          <tr className="border-b border-border">
            <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
              Request ID
            </th>
            <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
              Service
            </th>
            <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
              Customer
            </th>
            {!compact && (
              <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                Location
              </th>
            )}
            <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
              Date
            </th>
            <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
              Status
            </th>
            {!compact && (
              <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                Est. Cost
              </th>
            )}
            <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider text-right">
              Action
            </th>
          </tr>
        </thead>
        <tbody className="divide-y divide-border">
          {requests.map((req) => (
            <tr
              key={req.id}
              className="hover:bg-primary/3 transition-colors duration-150"
            >
              <td className="py-4 text-sm font-semibold text-navy">
                #{req.id}
              </td>
              <td className="py-4 text-sm text-navy">{req.service}</td>
              <td className="py-4 text-sm text-muted">{req.customer}</td>
              {!compact && (
                <td className="py-4 text-sm text-muted">{req.location}</td>
              )}
              <td className="py-4 text-sm text-muted">{req.date}</td>
              <td className="py-4">
                <StatusBadge status={req.status} />
              </td>
              {!compact && (
                <td className="py-4 text-sm font-medium text-navy">
                  {req.estimatedCost}
                </td>
              )}
              <td className="py-4 text-right">
                <Link
                  href={`/provider/requests/${req.id}`}
                  className="inline-flex items-center gap-1.5 px-3 py-1.5 text-xs font-medium text-primary bg-primary/8 hover:bg-primary/15 rounded-lg transition-colors duration-200"
                >
                  <Eye className="w-3.5 h-3.5" />
                  View
                </Link>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
