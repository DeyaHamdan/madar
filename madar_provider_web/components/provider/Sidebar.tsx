"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import Image from "next/image";
import {
  LayoutDashboard,
  FileText,
  Navigation,
  Upload,
  CreditCard,
  Building2,
  LogOut,
} from "lucide-react";

const navItems = [
  { label: "Dashboard", href: "/provider/dashboard", icon: LayoutDashboard },
  { label: "Requests", href: "/provider/requests", icon: FileText },
  { label: "Missions", href: "/provider/missions", icon: Navigation },
  { label: "Results", href: "/provider/results", icon: Upload },
  { label: "Payments", href: "/provider/payments", icon: CreditCard },
  { label: "Profile", href: "/provider/profile", icon: Building2 },
];

export default function Sidebar() {
  const pathname = usePathname();

  return (
    <aside className="fixed left-0 top-0 bottom-0 w-64 bg-navy flex flex-col z-30">
      {/* Logo */}
      <div className="px-6 py-6 border-b border-white/10">
        <Link href="/provider/dashboard" className="flex items-center gap-3">
          <Image
            src="/brand/madar_logo.png"
            alt="Madar"
            width={36}
            height={36}
            className="rounded-lg"
          />
          <div>
            <h1 className="text-white font-bold text-lg tracking-tight">
              Madar
            </h1>
            <p className="text-white/50 text-[11px] font-medium -mt-0.5">
              Provider Portal
            </p>
          </div>
        </Link>
      </div>

      {/* Navigation */}
      <nav className="flex-1 px-3 py-4 space-y-1 overflow-y-auto">
        {navItems.map((item) => {
          const isActive =
            pathname === item.href || pathname.startsWith(item.href + "/");
          return (
            <Link
              key={item.href}
              href={item.href}
              className={`sidebar-link flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium transition-all duration-200 ${
                isActive
                  ? "active bg-primary/15 text-primary"
                  : "text-white/60 hover:text-white hover:bg-white/5"
              }`}
            >
              <item.icon className="w-5 h-5 flex-shrink-0" />
              <span>{item.label}</span>
              {isActive && (
                <div className="ml-auto w-1.5 h-1.5 rounded-full bg-primary" />
              )}
            </Link>
          );
        })}
      </nav>

      {/* Footer */}
      <div className="px-3 py-4 border-t border-white/10">
        <Link
          href="/login"
          className="flex items-center gap-3 px-4 py-3 rounded-xl text-sm font-medium text-white/40 hover:text-white/70 hover:bg-white/5 transition-all duration-200"
        >
          <LogOut className="w-5 h-5" />
          <span>Sign Out</span>
        </Link>
      </div>
    </aside>
  );
}
