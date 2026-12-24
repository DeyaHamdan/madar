"use client";

import { Navigation, MapPin, Clock, ArrowRight } from "lucide-react";
import Link from "next/link";
import StatusBadge from "@/components/provider/StatusBadge";
import { mockMissions, type RequestStatus } from "@/lib/mock-data";

const missionStatusMap: Record<string, RequestStatus> = {
  Scheduled: "Approved",
  "In Progress": "In Progress",
  Completed: "Completed",
  Cancelled: "Rejected",
};

export default function MissionsPage() {
  return (
    <div className="space-y-6">
      {/* Header */}
      <div>
        <h1 className="text-2xl font-bold text-navy">Missions</h1>
        <p className="text-muted text-sm mt-1">
          Track active and upcoming drone missions.
        </p>
      </div>

      {/* Mission cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
        {mockMissions.map((mission) => (
          <div
            key={mission.id}
            className="bg-card rounded-2xl border border-border p-6 shadow-sm hover:shadow-md transition-shadow duration-200 group"
          >
            {/* Top row */}
            <div className="flex items-start justify-between mb-4">
              <div className="flex items-center gap-3">
                <div className="p-2.5 rounded-xl bg-primary/10 group-hover:bg-primary/15 transition-colors">
                  <Navigation className="w-5 h-5 text-primary" />
                </div>
                <div>
                  <p className="text-sm font-bold text-navy">
                    Mission {mission.id}
                  </p>
                  <p className="text-xs text-muted">Req #{mission.requestId}</p>
                </div>
              </div>
              <StatusBadge status={missionStatusMap[mission.status]} />
            </div>

            {/* Details */}
            <div className="space-y-2.5 mb-4">
              <div className="flex items-center gap-2 text-sm">
                <span className="text-muted w-20">Service:</span>
                <span className="font-medium text-navy">
                  {mission.service}
                </span>
              </div>
              <div className="flex items-center gap-2 text-sm">
                <span className="text-muted w-20">Customer:</span>
                <span className="font-medium text-navy">
                  {mission.customer}
                </span>
              </div>
              <div className="flex items-start gap-2 text-sm">
                <MapPin className="w-4 h-4 text-muted mt-0.5 flex-shrink-0" />
                <span className="text-navy">{mission.location}</span>
              </div>
              <div className="flex items-center gap-2 text-sm">
                <Clock className="w-4 h-4 text-muted flex-shrink-0" />
                <span className="text-muted">
                  {mission.date} • {mission.time}
                </span>
              </div>
            </div>

            {/* Drone & Pilot */}
            <div className="border-t border-border pt-3 mb-4 grid grid-cols-2 gap-3">
              <div>
                <p className="text-[11px] text-muted uppercase tracking-wider">
                  Drone
                </p>
                <p className="text-xs font-semibold text-navy mt-0.5">
                  {mission.drone}
                </p>
              </div>
              <div>
                <p className="text-[11px] text-muted uppercase tracking-wider">
                  Pilot
                </p>
                <p className="text-xs font-semibold text-navy mt-0.5">
                  {mission.pilot}
                </p>
              </div>
            </div>

            {/* Next action */}
            <div className="flex items-center justify-between">
              <span className="text-xs text-primary font-medium bg-primary/8 px-3 py-1.5 rounded-lg">
                Next: {mission.nextAction}
              </span>
              <Link
                href={`/provider/requests/${mission.requestId}`}
                className="text-xs text-muted hover:text-primary flex items-center gap-1 transition-colors"
              >
                Details
                <ArrowRight className="w-3 h-3" />
              </Link>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
