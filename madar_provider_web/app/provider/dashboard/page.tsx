"use client";

import {
  FileText,
  Navigation,
  CheckCircle2,
  DollarSign,
  Plus,
  ArrowRight,
  Clock,
} from "lucide-react";
import Link from "next/link";
import StatCard from "@/components/provider/StatCard";
import RequestsTable from "@/components/provider/RequestsTable";
import StatusBadge from "@/components/provider/StatusBadge";
import {
  kpiData,
  mockRequests,
  mockMissions,
  statusDistribution,
} from "@/lib/mock-data";

export default function DashboardPage() {
  const recentRequests = mockRequests.slice(0, 3);
  const activeMission = mockMissions.find((m) => m.status === "In Progress");
  const totalStatusCount = statusDistribution.reduce(
    (sum, s) => sum + s.value,
    0
  );

  return (
    <div className="space-y-8">
      {/* Page header */}
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold text-navy">Dashboard</h1>
          <p className="text-muted text-sm mt-1">
            Welcome back, Sky Vision. Here&apos;s your overview.
          </p>
        </div>
        <Link
          href="/provider/requests"
          className="flex items-center gap-2 px-5 py-2.5 bg-primary hover:bg-primary-dark text-white rounded-xl text-sm font-medium transition-all duration-200 shadow-sm hover:shadow-md"
        >
          <Plus className="w-4 h-4" />
          View Requests
        </Link>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-5">
        <StatCard
          title="New Requests"
          value={kpiData.newRequests}
          icon={FileText}
          trend="+3 this week"
          color="text-primary"
        />
        <StatCard
          title="Active Missions"
          value={kpiData.activeMissions}
          icon={Navigation}
          color="text-inprogress"
        />
        <StatCard
          title="Completed"
          value={kpiData.completed}
          icon={CheckCircle2}
          trend="+5 this month"
          color="text-approved"
        />
        <StatCard
          title="Revenue"
          value={kpiData.revenue}
          icon={DollarSign}
          trend="+12% vs last month"
          color="text-primary"
        />
      </div>

      {/* Main content grid */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Recent Requests — 2 cols */}
        <div className="lg:col-span-2 bg-card rounded-2xl border border-border p-6 shadow-sm">
          <div className="flex items-center justify-between mb-5">
            <h2 className="text-lg font-semibold text-navy">
              Recent Requests
            </h2>
            <Link
              href="/provider/requests"
              className="flex items-center gap-1 text-sm font-medium text-primary hover:text-primary-dark transition-colors"
            >
              View all
              <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
          <RequestsTable requests={recentRequests} compact />
        </div>

        {/* Right column */}
        <div className="space-y-6">
          {/* Active Mission Card */}
          {activeMission && (
            <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
              <div className="flex items-center justify-between mb-4">
                <h2 className="text-lg font-semibold text-navy">
                  Active Mission
                </h2>
                <StatusBadge status="In Progress" />
              </div>
              <div className="space-y-3">
                <div className="flex items-center gap-2 text-sm">
                  <span className="text-muted w-20">Service:</span>
                  <span className="font-medium text-navy">
                    {activeMission.service}
                  </span>
                </div>
                <div className="flex items-center gap-2 text-sm">
                  <span className="text-muted w-20">Customer:</span>
                  <span className="font-medium text-navy">
                    {activeMission.customer}
                  </span>
                </div>
                <div className="flex items-center gap-2 text-sm">
                  <span className="text-muted w-20">Location:</span>
                  <span className="font-medium text-navy">
                    {activeMission.location}
                  </span>
                </div>
                <div className="flex items-center gap-2 text-sm">
                  <span className="text-muted w-20">Drone:</span>
                  <span className="font-medium text-navy">
                    {activeMission.drone}
                  </span>
                </div>
                <div className="flex items-center gap-2 text-sm">
                  <span className="text-muted w-20">Pilot:</span>
                  <span className="font-medium text-navy">
                    {activeMission.pilot}
                  </span>
                </div>
              </div>
              <Link
                href="/provider/missions"
                className="mt-4 flex items-center gap-1 text-sm font-medium text-primary hover:text-primary-dark transition-colors"
              >
                View details
                <ArrowRight className="w-4 h-4" />
              </Link>
            </div>
          )}

          {/* Status Distribution */}
          <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
            <h2 className="text-lg font-semibold text-navy mb-4">
              Status Overview
            </h2>
            <div className="space-y-3">
              {statusDistribution.map((item) => (
                <div key={item.name} className="space-y-1.5">
                  <div className="flex items-center justify-between text-sm">
                    <span className="text-muted">{item.name}</span>
                    <span className="font-semibold text-navy">
                      {item.value}
                    </span>
                  </div>
                  <div className="w-full h-2 bg-border rounded-full overflow-hidden">
                    <div
                      className="h-full rounded-full transition-all duration-700 ease-out"
                      style={{
                        width: `${(item.value / totalStatusCount) * 100}%`,
                        backgroundColor: item.color,
                      }}
                    />
                  </div>
                </div>
              ))}
            </div>
          </div>

          {/* Quick Actions */}
          <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
            <h2 className="text-lg font-semibold text-navy mb-4">
              Quick Actions
            </h2>
            <div className="grid grid-cols-2 gap-3">
              {[
                {
                  label: "Requests",
                  href: "/provider/requests",
                  icon: FileText,
                },
                {
                  label: "Missions",
                  href: "/provider/missions",
                  icon: Navigation,
                },
                {
                  label: "Results",
                  href: "/provider/results",
                  icon: CheckCircle2,
                },
                {
                  label: "Payments",
                  href: "/provider/payments",
                  icon: DollarSign,
                },
              ].map((action) => (
                <Link
                  key={action.label}
                  href={action.href}
                  className="flex flex-col items-center gap-2 p-4 rounded-xl border border-border hover:border-primary/30 hover:bg-primary/5 transition-all duration-200 group"
                >
                  <action.icon className="w-5 h-5 text-muted group-hover:text-primary transition-colors" />
                  <span className="text-xs font-medium text-muted group-hover:text-navy transition-colors">
                    {action.label}
                  </span>
                </Link>
              ))}
            </div>
          </div>
        </div>
      </div>

      {/* Upcoming schedule */}
      <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
        <h2 className="text-lg font-semibold text-navy mb-5">
          Upcoming Schedule
        </h2>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {mockMissions
            .filter((m) => m.status !== "Completed")
            .map((mission) => (
              <div
                key={mission.id}
                className="flex items-start gap-4 p-4 rounded-xl border border-border hover:border-primary/20 hover:bg-primary/3 transition-all duration-200"
              >
                <div className="p-2 rounded-lg bg-primary/10">
                  <Clock className="w-5 h-5 text-primary" />
                </div>
                <div className="flex-1 min-w-0">
                  <p className="text-sm font-semibold text-navy truncate">
                    {mission.service}
                  </p>
                  <p className="text-xs text-muted mt-0.5">
                    {mission.date} • {mission.time}
                  </p>
                  <p className="text-xs text-muted mt-1">
                    {mission.customer} — {mission.location}
                  </p>
                </div>
              </div>
            ))}
        </div>
      </div>
    </div>
  );
}
