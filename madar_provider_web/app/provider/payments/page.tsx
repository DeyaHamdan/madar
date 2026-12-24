"use client";

import { DollarSign, TrendingUp, Clock, RotateCcw } from "lucide-react";
import StatCard from "@/components/provider/StatCard";
import { mockPayments } from "@/lib/mock-data";

const paymentStatusStyles: Record<string, string> = {
  Paid: "bg-approved-bg text-green-700 border-green-300",
  Pending: "bg-pending-bg text-yellow-700 border-yellow-300",
  Refunded: "bg-rejected-bg text-red-700 border-red-300",
};

export default function PaymentsPage() {
  const paidTotal = mockPayments
    .filter((p) => p.status === "Paid")
    .reduce((sum, p) => sum + parseInt(p.amount), 0);
  const pendingTotal = mockPayments
    .filter((p) => p.status === "Pending")
    .reduce((sum, p) => sum + parseInt(p.amount), 0);
  const refundedTotal = mockPayments
    .filter((p) => p.status === "Refunded")
    .reduce((sum, p) => sum + parseInt(p.amount), 0);

  return (
    <div className="space-y-6">
      {/* Header */}
      <div>
        <h1 className="text-2xl font-bold text-navy">Payments</h1>
        <p className="text-muted text-sm mt-1">
          Track revenue and payment status for your services.
        </p>
      </div>

      {/* Revenue summary */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-5">
        <StatCard
          title="Total Received"
          value={`${paidTotal} JD`}
          icon={TrendingUp}
          color="text-approved"
        />
        <StatCard
          title="Pending"
          value={`${pendingTotal} JD`}
          icon={Clock}
          color="text-pending"
        />
        <StatCard
          title="Refunded"
          value={`${refundedTotal} JD`}
          icon={RotateCcw}
          color="text-rejected"
        />
      </div>

      {/* Payment table */}
      <div className="bg-card rounded-2xl border border-border p-6 shadow-sm">
        <h2 className="text-lg font-semibold text-navy mb-5">
          Payment History
        </h2>
        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="border-b border-border">
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Payment ID
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Request
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Customer
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Service
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Amount
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Date
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Method
                </th>
                <th className="pb-3 text-xs font-semibold text-muted uppercase tracking-wider">
                  Status
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-border">
              {mockPayments.map((payment) => (
                <tr
                  key={payment.id}
                  className="hover:bg-primary/3 transition-colors duration-150"
                >
                  <td className="py-4 text-sm font-semibold text-navy">
                    {payment.id}
                  </td>
                  <td className="py-4 text-sm text-primary font-medium">
                    #{payment.requestId}
                  </td>
                  <td className="py-4 text-sm text-navy">
                    {payment.customer}
                  </td>
                  <td className="py-4 text-sm text-muted">
                    {payment.service}
                  </td>
                  <td className="py-4 text-sm font-semibold text-navy">
                    {payment.amount}
                  </td>
                  <td className="py-4 text-sm text-muted">{payment.date}</td>
                  <td className="py-4 text-sm text-muted">
                    {payment.method}
                  </td>
                  <td className="py-4">
                    <span
                      className={`inline-flex items-center px-3 py-1 rounded-full text-xs font-semibold border ${paymentStatusStyles[payment.status]}`}
                    >
                      {payment.status}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}
