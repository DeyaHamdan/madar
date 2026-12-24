"use client";

import { use } from "react";
import Link from "next/link";
import { ArrowLeft, Calendar, Clock, Mountain, MapPin, User, Mail, Phone, AlertTriangle, Paperclip } from "lucide-react";
import { mockRequests } from "@/lib/mock-data";
import StatusBadge from "@/components/provider/StatusBadge";
import DetailCard from "@/components/provider/DetailCard";
import MapPreview from "@/components/provider/MapPreview";
import ActionPanel from "@/components/provider/ActionPanel";

export default function RequestDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = use(params);
  const request = mockRequests.find((r) => r.id === id);

  if (!request) {
    return (
      <div className="flex flex-col items-center justify-center py-32 space-y-4">
        <p className="text-lg text-muted">Request #{id} not found</p>
        <Link
          href="/provider/requests"
          className="text-primary font-medium hover:text-primary-dark"
        >
          ← Back to Requests
        </Link>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      {/* Back + Header */}
      <div className="flex items-center justify-between">
        <div className="flex items-center gap-4">
          <Link
            href="/provider/requests"
            className="p-2 rounded-xl border border-border hover:bg-primary/5 transition-colors"
          >
            <ArrowLeft className="w-5 h-5 text-muted" />
          </Link>
          <div>
            <div className="flex items-center gap-3">
              <h1 className="text-2xl font-bold text-navy">
                Request #{request.id}
              </h1>
              <StatusBadge status={request.status} />
            </div>
            <p className="text-muted text-sm mt-0.5">
              {request.service} • {request.date}
            </p>
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Left column — details */}
        <div className="lg:col-span-2 space-y-6">
          {/* Request Summary */}
          <DetailCard title="Request Summary">
            <div className="grid grid-cols-2 gap-4">
              <div>
                <p className="text-xs text-muted mb-1">Service</p>
                <p className="text-sm font-semibold text-navy">
                  {request.service}
                </p>
              </div>
              <div>
                <p className="text-xs text-muted mb-1">Estimated Cost</p>
                <p className="text-sm font-semibold text-navy">
                  {request.estimatedCost}
                </p>
              </div>
              <div>
                <p className="text-xs text-muted mb-1">Provider</p>
                <p className="text-sm font-semibold text-navy">
                  {request.provider}
                </p>
              </div>
              <div>
                <p className="text-xs text-muted mb-1">Status</p>
                <StatusBadge status={request.status} />
              </div>
            </div>
          </DetailCard>

          {/* Customer Information */}
          <DetailCard title="Customer Information">
            <div className="space-y-3">
              <div className="flex items-center gap-3">
                <User className="w-4 h-4 text-muted" />
                <div>
                  <p className="text-sm font-semibold text-navy">
                    {request.customer}
                  </p>
                </div>
              </div>
              <div className="flex items-center gap-3">
                <Mail className="w-4 h-4 text-muted" />
                <p className="text-sm text-navy">{request.customerEmail}</p>
              </div>
              <div className="flex items-center gap-3">
                <Phone className="w-4 h-4 text-muted" />
                <p className="text-sm text-navy">{request.customerPhone}</p>
              </div>
            </div>
          </DetailCard>

          {/* Mission Purpose */}
          <DetailCard title="Mission Purpose">
            <p className="text-sm text-navy leading-relaxed">
              {request.missionPurpose}
            </p>
          </DetailCard>

          {/* Location & Map */}
          <DetailCard title="Location">
            <div className="space-y-4">
              <div className="flex items-center gap-2">
                <MapPin className="w-4 h-4 text-primary" />
                <p className="text-sm font-medium text-navy">
                  {request.location}, {request.city}
                </p>
              </div>
              <MapPreview
                src={request.mapImage}
                location={`${request.location}, ${request.city}`}
              />
            </div>
          </DetailCard>

          {/* Schedule & Altitude */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
            <DetailCard title="Schedule">
              <div className="space-y-3">
                <div className="flex items-center gap-3">
                  <Calendar className="w-4 h-4 text-primary" />
                  <p className="text-sm font-medium text-navy">
                    {request.date}
                  </p>
                </div>
                <div className="flex items-center gap-3">
                  <Clock className="w-4 h-4 text-primary" />
                  <p className="text-sm font-medium text-navy">
                    {request.time}
                  </p>
                </div>
              </div>
            </DetailCard>
            <DetailCard title="Estimated Altitude">
              <div className="flex items-center gap-3">
                <Mountain className="w-4 h-4 text-primary" />
                <p className="text-sm font-semibold text-navy">
                  {request.altitude}
                </p>
              </div>
            </DetailCard>
          </div>

          {/* Special Requirements */}
          <DetailCard title="Special Requirements">
            <div className="flex flex-wrap gap-2">
              {request.requirements.map((req) => (
                <span
                  key={req}
                  className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-primary/8 text-primary text-xs font-medium"
                >
                  <AlertTriangle className="w-3 h-3" />
                  {req}
                </span>
              ))}
            </div>
          </DetailCard>

          {/* Attachments placeholder */}
          <DetailCard title="Attachments">
            <div className="flex items-center gap-3 py-6 justify-center border-2 border-dashed border-border rounded-xl">
              <Paperclip className="w-5 h-5 text-muted" />
              <p className="text-sm text-muted">
                No attachments uploaded yet
              </p>
            </div>
          </DetailCard>
        </div>

        {/* Right column — actions + service details */}
        <div className="space-y-6">
          {/* Action Panel */}
          <ActionPanel requestId={request.id} />

          {/* Drone & Pilot */}
          <DetailCard title="Assigned Resources">
            <div className="space-y-4">
              <div>
                <p className="text-xs text-muted mb-1">Drone</p>
                <p className="text-sm font-semibold text-navy">
                  {request.drone}
                </p>
              </div>
              <div>
                <p className="text-xs text-muted mb-1">Pilot</p>
                <p className="text-sm font-semibold text-navy">
                  {request.pilot}
                </p>
              </div>
            </div>
          </DetailCard>
        </div>
      </div>
    </div>
  );
}
