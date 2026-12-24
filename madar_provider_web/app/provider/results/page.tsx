"use client";

import { useState } from "react";
import { Upload, Camera, Video, FileText, CheckCircle2 } from "lucide-react";
import { useToast } from "@/components/provider/ToastProvider";
import StatusBadge from "@/components/provider/StatusBadge";
import { mockMissions } from "@/lib/mock-data";

export default function ResultsPage() {
  const { showToast } = useToast();
  const completedMissions = mockMissions.filter(
    (m) => m.status === "Completed"
  );
  const [uploadedItems, setUploadedItems] = useState<Record<string, string[]>>(
    {}
  );

  const handleUpload = (missionId: string, type: string) => {
    setUploadedItems((prev) => ({
      ...prev,
      [missionId]: [...(prev[missionId] || []), type],
    }));
    showToast(`${type} uploaded for Mission ${missionId}`, "success");
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div>
        <h1 className="text-2xl font-bold text-navy">Mission Results</h1>
        <p className="text-muted text-sm mt-1">
          Upload deliverables for completed missions.
        </p>
      </div>

      {/* Completed missions */}
      {completedMissions.length > 0 ? (
        <div className="space-y-5">
          {completedMissions.map((mission) => (
            <div
              key={mission.id}
              className="bg-card rounded-2xl border border-border p-6 shadow-sm"
            >
              <div className="flex items-center justify-between mb-5">
                <div>
                  <div className="flex items-center gap-3">
                    <h3 className="text-lg font-semibold text-navy">
                      Mission {mission.id}
                    </h3>
                    <StatusBadge status="Completed" />
                  </div>
                  <p className="text-sm text-muted mt-0.5">
                    {mission.service} • {mission.customer} •{" "}
                    {mission.location}
                  </p>
                </div>
                <p className="text-sm text-muted">{mission.date}</p>
              </div>

              {/* Upload grid */}
              <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                {[
                  { type: "Photos", icon: Camera, label: "Upload Photos" },
                  { type: "Videos", icon: Video, label: "Upload Videos" },
                  { type: "Report", icon: FileText, label: "Upload Report" },
                ].map(({ type, icon: Icon, label }) => {
                  const isUploaded = (
                    uploadedItems[mission.id] || []
                  ).includes(type);
                  return (
                    <button
                      key={type}
                      onClick={() => handleUpload(mission.id, type)}
                      disabled={isUploaded}
                      className={`flex flex-col items-center gap-3 py-8 rounded-xl border-2 border-dashed transition-all duration-200 cursor-pointer ${
                        isUploaded
                          ? "border-approved/40 bg-approved-bg"
                          : "border-border hover:border-primary/40 hover:bg-primary/5"
                      }`}
                    >
                      {isUploaded ? (
                        <CheckCircle2 className="w-8 h-8 text-approved" />
                      ) : (
                        <Icon className="w-8 h-8 text-muted" />
                      )}
                      <div className="text-center">
                        <p
                          className={`text-sm font-medium ${
                            isUploaded ? "text-green-700" : "text-navy"
                          }`}
                        >
                          {isUploaded ? `${type} Uploaded` : label}
                        </p>
                        <p className="text-xs text-muted mt-0.5">
                          {isUploaded ? "✓ Complete" : "Click to upload"}
                        </p>
                      </div>
                    </button>
                  );
                })}
              </div>
            </div>
          ))}
        </div>
      ) : (
        <div className="bg-card rounded-2xl border border-border p-16 text-center shadow-sm">
          <Upload className="w-12 h-12 text-muted mx-auto mb-4" />
          <p className="text-lg font-semibold text-navy mb-1">
            No completed missions
          </p>
          <p className="text-sm text-muted">
            Completed missions will appear here for result uploads.
          </p>
        </div>
      )}
    </div>
  );
}
