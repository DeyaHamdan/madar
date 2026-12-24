"use client";

import { useState } from "react";
import { Filter } from "lucide-react";
import RequestsTable from "@/components/provider/RequestsTable";
import { mockRequests, RequestStatus } from "@/lib/mock-data";

const filterTabs: (RequestStatus | "All")[] = [
  "All",
  "Pending",
  "Approved",
  "In Progress",
  "Completed",
  "Rejected",
];

export default function RequestsPage() {
  const [activeFilter, setActiveFilter] = useState<RequestStatus | "All">(
    "All"
  );

  const filteredRequests =
    activeFilter === "All"
      ? mockRequests
      : mockRequests.filter((r) => r.status === activeFilter);

  return (
    <div className="space-y-6">
      {/* Header */}
      <div>
        <h1 className="text-2xl font-bold text-navy">Service Requests</h1>
        <p className="text-muted text-sm mt-1">
          Manage incoming service requests from the Madar platform.
        </p>
      </div>

      {/* Filter tabs */}
      <div className="flex items-center gap-2 flex-wrap">
        <Filter className="w-4 h-4 text-muted mr-1" />
        {filterTabs.map((tab) => (
          <button
            key={tab}
            onClick={() => setActiveFilter(tab)}
            className={`px-4 py-2 rounded-xl text-sm font-medium transition-all duration-200 cursor-pointer ${
              activeFilter === tab
                ? "bg-primary text-white shadow-sm"
                : "bg-card text-muted border border-border hover:border-primary/30 hover:text-navy"
            }`}
          >
            {tab}
          </button>
        ))}
      </div>

      {/* Table */}
      <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
        {filteredRequests.length > 0 ? (
          <RequestsTable requests={filteredRequests} />
        ) : (
          <div className="text-center py-16">
            <p className="text-muted text-sm">
              No requests found with status &ldquo;{activeFilter}&rdquo;
            </p>
          </div>
        )}
      </div>
    </div>
  );
}
