"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import Image from "next/image";
import { Eye, EyeOff, ArrowRight } from "lucide-react";

export default function LoginPage() {
  const router = useRouter();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [loading, setLoading] = useState(false);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);
    setTimeout(() => {
      router.push("/provider/dashboard");
    }, 600);
  };

  return (
    <div className="min-h-screen bg-bg flex">
      {/* Left panel — branding */}
      <div className="hidden lg:flex lg:w-1/2 bg-navy relative overflow-hidden items-center justify-center">
        {/* Background pattern */}
        <div className="absolute inset-0 opacity-[0.03]">
          <div
            className="absolute inset-0"
            style={{
              backgroundImage:
                "radial-gradient(circle at 1px 1px, white 1px, transparent 0)",
              backgroundSize: "40px 40px",
            }}
          />
        </div>

        {/* Teal accent glow */}
        <div className="absolute top-1/4 -left-32 w-96 h-96 bg-primary/20 rounded-full blur-[120px]" />
        <div className="absolute bottom-1/4 -right-32 w-96 h-96 bg-primary/15 rounded-full blur-[120px]" />

        <div className="relative z-10 text-center px-12 max-w-lg">
          <Image
            src="/brand/madar_full_logo.png"
            alt="Madar"
            width={200}
            height={80}
            className="mx-auto mb-10"
          />
          <h2 className="text-white text-3xl font-bold mb-4 leading-tight">
            Licensed Drone
            <br />
            Service Provider Portal
          </h2>
          <p className="text-white/50 text-base leading-relaxed">
            Manage your requests, missions, fleet, and team from one
            centralized dashboard. Built for Jordan&apos;s regulated drone
            service ecosystem.
          </p>

          {/* Decorative cards */}
          <div className="mt-12 flex justify-center gap-3">
            {["Requests", "Missions", "Fleet"].map((item) => (
              <div
                key={item}
                className="bg-white/5 backdrop-blur-sm border border-white/10 rounded-xl px-5 py-3 text-white/70 text-sm font-medium"
              >
                {item}
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Right panel — login form */}
      <div className="flex-1 flex items-center justify-center p-8">
        <div className="w-full max-w-md">
          {/* Mobile logo */}
          <div className="lg:hidden text-center mb-10">
            <Image
              src="/brand/madar_logo.png"
              alt="Madar"
              width={56}
              height={56}
              className="mx-auto mb-4"
            />
            <h1 className="text-navy text-2xl font-bold">Madar Provider</h1>
          </div>

          <div className="space-y-2 mb-8">
            <h2 className="text-2xl font-bold text-navy">Welcome back</h2>
            <p className="text-muted text-sm">
              Sign in to access your provider dashboard
            </p>
          </div>

          <form onSubmit={handleSubmit} className="space-y-5">
            {/* Email */}
            <div className="space-y-2">
              <label
                htmlFor="email"
                className="block text-sm font-medium text-navy"
              >
                Email Address
              </label>
              <input
                id="email"
                type="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="provider@company.com"
                className="w-full px-4 py-3 rounded-xl border border-border bg-card text-navy text-sm placeholder:text-muted/60 focus:outline-none focus:ring-2 focus:ring-primary/30 focus:border-primary transition-all duration-200"
              />
            </div>

            {/* Password */}
            <div className="space-y-2">
              <label
                htmlFor="password"
                className="block text-sm font-medium text-navy"
              >
                Password
              </label>
              <div className="relative">
                <input
                  id="password"
                  type={showPassword ? "text" : "password"}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  placeholder="••••••••"
                  className="w-full px-4 py-3 rounded-xl border border-border bg-card text-navy text-sm placeholder:text-muted/60 focus:outline-none focus:ring-2 focus:ring-primary/30 focus:border-primary transition-all duration-200 pr-12"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword(!showPassword)}
                  className="absolute right-4 top-1/2 -translate-y-1/2 text-muted hover:text-navy transition-colors"
                >
                  {showPassword ? (
                    <EyeOff className="w-4 h-4" />
                  ) : (
                    <Eye className="w-4 h-4" />
                  )}
                </button>
              </div>
            </div>

            {/* Forgot password link */}
            <div className="flex items-center justify-between">
              <label className="flex items-center gap-2 text-sm text-muted cursor-pointer">
                <input
                  type="checkbox"
                  className="w-4 h-4 rounded border-border text-primary focus:ring-primary"
                />
                Remember me
              </label>
              <button
                type="button"
                className="text-sm text-primary font-medium hover:text-primary-dark transition-colors"
              >
                Forgot password?
              </button>
            </div>

            {/* Submit */}
            <button
              type="submit"
              disabled={loading}
              className="w-full flex items-center justify-center gap-2 px-6 py-3.5 bg-primary hover:bg-primary-dark text-white rounded-xl font-semibold text-sm transition-all duration-200 shadow-md hover:shadow-lg disabled:opacity-60 cursor-pointer"
            >
              {loading ? (
                <div className="w-5 h-5 border-2 border-white/30 border-t-white rounded-full animate-spin" />
              ) : (
                <>
                  Sign In
                  <ArrowRight className="w-4 h-4" />
                </>
              )}
            </button>
          </form>

          {/* Footer text */}
          <p className="mt-8 text-center text-xs text-muted">
            Madar Provider Portal — Licensed Drone Services Platform
            <br />
            <span className="text-muted/60">Jordan Civil Aviation Authority</span>
          </p>
        </div>
      </div>
    </div>
  );
}
