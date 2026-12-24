"use client";

import { Search, Bell } from "lucide-react";
import Image from "next/image";

export default function Topbar() {
  return (
    <header className="fixed top-0 left-64 right-0 h-16 bg-card border-b border-border flex items-center justify-between px-8 z-20">
      {/* Search */}
      <div className="relative w-80">
        <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-muted" />
        <input
          type="text"
          placeholder="Search requests, missions..."
          className="w-full pl-10 pr-4 py-2.5 text-sm bg-bg rounded-xl border border-border focus:outline-none focus:ring-2 focus:ring-primary/30 focus:border-primary transition-all duration-200 placeholder:text-muted"
        />
      </div>

      {/* Right side */}
      <div className="flex items-center gap-5">
        {/* Notification bell */}
        <button className="relative p-2.5 rounded-xl hover:bg-bg transition-colors duration-200">
          <Bell className="w-5 h-5 text-muted" />
          <span className="absolute top-1.5 right-1.5 w-2.5 h-2.5 bg-primary rounded-full border-2 border-card" />
        </button>

        {/* Divider */}
        <div className="w-px h-8 bg-border" />

        {/* Company info */}
        <div className="flex items-center gap-3">
          <Image
            src="/images/avatars/company_avatar.png"
            alt="Sky Vision"
            width={36}
            height={36}
            className="rounded-full border-2 border-primary/20"
          />
          <div>
            <p className="text-sm font-semibold text-navy">Sky Vision</p>
            <p className="text-xs text-muted">Licensed Provider</p>
          </div>
        </div>
      </div>
    </header>
  );
}
