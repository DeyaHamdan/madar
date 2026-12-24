"use client";

import Sidebar from "./Sidebar";
import Topbar from "./Topbar";
import { ToastProvider } from "./ToastProvider";

export default function ProviderShell({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <ToastProvider>
      <div className="min-h-screen bg-bg">
        <Sidebar />
        <Topbar />
        <main className="ml-64 pt-16">
          <div className="p-8">{children}</div>
        </main>
      </div>
    </ToastProvider>
  );
}
