"use client";

import Image from "next/image";
import {
  Building2,
  Mail,
  Phone,
  MapPin,
  FileCheck,
  Edit3,
  Cpu,
} from "lucide-react";
import DetailCard from "@/components/provider/DetailCard";
import { useToast } from "@/components/provider/ToastProvider";
import { mockCompanyProfile, mockDrones, mockPilots } from "@/lib/mock-data";

export default function ProfilePage() {
  const { showToast } = useToast();
  const profile = mockCompanyProfile;

  const handleEdit = (section: string) => {
    showToast(`Edit ${section} — coming soon`, "info");
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div>
        <h1 className="text-2xl font-bold text-navy">Company Profile</h1>
        <p className="text-muted text-sm mt-1">
          Manage your company information and fleet.
        </p>
      </div>

      {/* Profile header card */}
      <div className="bg-card rounded-2xl border border-border p-8 shadow-sm">
        <div className="flex items-start gap-6">
          <Image
            src={profile.avatar}
            alt={profile.name}
            width={80}
            height={80}
            className="rounded-2xl border-2 border-primary/20"
          />
          <div className="flex-1">
            <div className="flex items-center justify-between">
              <div>
                <h2 className="text-xl font-bold text-navy">{profile.name}</h2>
                <p className="text-sm text-muted mt-0.5">
                  Licensed Drone Service Provider
                </p>
              </div>
              <button
                onClick={() => handleEdit("Company Info")}
                className="flex items-center gap-2 px-4 py-2 bg-primary/8 hover:bg-primary/15 text-primary rounded-xl text-sm font-medium transition-colors cursor-pointer"
              >
                <Edit3 className="w-4 h-4" />
                Edit Profile
              </button>
            </div>
            <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mt-5">
              <div className="flex items-center gap-2 text-sm">
                <FileCheck className="w-4 h-4 text-primary" />
                <span className="text-muted">{profile.licenseNumber}</span>
              </div>
              <div className="flex items-center gap-2 text-sm">
                <Mail className="w-4 h-4 text-primary" />
                <span className="text-muted">{profile.email}</span>
              </div>
              <div className="flex items-center gap-2 text-sm">
                <Phone className="w-4 h-4 text-primary" />
                <span className="text-muted">{profile.phone}</span>
              </div>
              <div className="flex items-center gap-2 text-sm">
                <MapPin className="w-4 h-4 text-primary" />
                <span className="text-muted">{profile.address}</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Service Categories */}
        <DetailCard title="Service Categories">
          <div className="flex flex-wrap gap-2">
            {profile.serviceCategories.map((cat) => (
              <span
                key={cat}
                className="px-4 py-2 rounded-xl bg-primary/8 text-primary text-sm font-medium"
              >
                {cat}
              </span>
            ))}
          </div>
          <button
            onClick={() => handleEdit("Service Categories")}
            className="mt-4 flex items-center gap-1.5 text-sm text-primary font-medium hover:text-primary-dark transition-colors cursor-pointer"
          >
            <Edit3 className="w-3.5 h-3.5" />
            Edit Categories
          </button>
        </DetailCard>

        {/* Company Info */}
        <DetailCard title="Company Details">
          <div className="space-y-3">
            <div>
              <p className="text-xs text-muted mb-1">Company Name</p>
              <p className="text-sm font-semibold text-navy">{profile.name}</p>
            </div>
            <div>
              <p className="text-xs text-muted mb-1">License Number</p>
              <p className="text-sm font-semibold text-navy">
                {profile.licenseNumber}
              </p>
            </div>
            <div>
              <p className="text-xs text-muted mb-1">Contact Email</p>
              <p className="text-sm font-semibold text-navy">{profile.email}</p>
            </div>
            <div>
              <p className="text-xs text-muted mb-1">Phone</p>
              <p className="text-sm font-semibold text-navy">{profile.phone}</p>
            </div>
            <div>
              <p className="text-xs text-muted mb-1">Address</p>
              <p className="text-sm font-semibold text-navy">
                {profile.address}
              </p>
            </div>
          </div>
          <button
            onClick={() => handleEdit("Company Details")}
            className="mt-4 flex items-center gap-1.5 text-sm text-primary font-medium hover:text-primary-dark transition-colors cursor-pointer"
          >
            <Edit3 className="w-3.5 h-3.5" />
            Edit Details
          </button>
        </DetailCard>
      </div>

      {/* Drones */}
      <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
        <div className="flex items-center justify-between mb-5">
          <h3 className="text-sm font-semibold text-muted uppercase tracking-wider">
            Drones Owned
          </h3>
          <button
            onClick={() => handleEdit("Drones")}
            className="flex items-center gap-1.5 text-sm text-primary font-medium hover:text-primary-dark transition-colors cursor-pointer"
          >
            <Edit3 className="w-3.5 h-3.5" />
            Manage
          </button>
        </div>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {mockDrones.map((drone) => (
            <div
              key={drone.id}
              className="flex items-center gap-4 p-4 rounded-xl border border-border hover:border-primary/20 transition-colors"
            >
              <div className="p-3 rounded-xl bg-primary/8">
                <Cpu className="w-6 h-6 text-primary" />
              </div>
              <div>
                <p className="text-sm font-semibold text-navy">{drone.name}</p>
                <p
                  className={`text-xs font-medium mt-0.5 ${
                    drone.status === "Available"
                      ? "text-approved"
                      : drone.status === "In Mission"
                        ? "text-inprogress"
                        : "text-pending"
                  }`}
                >
                  {drone.status}
                </p>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Pilots */}
      <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
        <div className="flex items-center justify-between mb-5">
          <h3 className="text-sm font-semibold text-muted uppercase tracking-wider">
            Pilots
          </h3>
          <button
            onClick={() => handleEdit("Pilots")}
            className="flex items-center gap-1.5 text-sm text-primary font-medium hover:text-primary-dark transition-colors cursor-pointer"
          >
            <Edit3 className="w-3.5 h-3.5" />
            Manage
          </button>
        </div>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {mockPilots.map((pilot) => (
            <div
              key={pilot.id}
              className="flex items-center gap-4 p-4 rounded-xl border border-border hover:border-primary/20 transition-colors"
            >
              <Image
                src={pilot.avatar}
                alt={pilot.name}
                width={44}
                height={44}
                className="rounded-full border-2 border-primary/20"
              />
              <div>
                <p className="text-sm font-semibold text-navy">{pilot.name}</p>
                <p className="text-xs text-muted">{pilot.license}</p>
                <p
                  className={`text-xs font-medium mt-0.5 ${
                    pilot.status === "Available"
                      ? "text-approved"
                      : pilot.status === "On Mission"
                        ? "text-inprogress"
                        : "text-muted"
                  }`}
                >
                  {pilot.status}
                </p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}
