// ─── Types ───────────────────────────────────────────────────────────────────

export type RequestStatus =
  | "Pending"
  | "Approved"
  | "Rejected"
  | "In Progress"
  | "Completed";

export interface ServiceRequest {
  id: string;
  service: string;
  customer: string;
  location: string;
  city: string;
  date: string;
  time: string;
  status: RequestStatus;
  estimatedCost: string;
  provider: string;
  drone: string;
  pilot: string;
  missionPurpose: string;
  altitude: string;
  requirements: string[];
  mapImage: string;
  customerEmail: string;
  customerPhone: string;
}

export interface Drone {
  id: string;
  name: string;
  model: string;
  image: string;
  status: "Available" | "In Mission" | "Maintenance";
}

export interface Pilot {
  id: string;
  name: string;
  avatar: string;
  license: string;
  status: "Available" | "On Mission" | "Off Duty";
}

export interface Mission {
  id: string;
  requestId: string;
  service: string;
  customer: string;
  location: string;
  drone: string;
  pilot: string;
  status: "Scheduled" | "In Progress" | "Completed" | "Cancelled";
  date: string;
  time: string;
  nextAction: string;
}

export interface Payment {
  id: string;
  requestId: string;
  customer: string;
  service: string;
  amount: string;
  date: string;
  status: "Paid" | "Pending" | "Refunded";
  method: string;
}

export interface CompanyProfile {
  name: string;
  licenseNumber: string;
  email: string;
  phone: string;
  address: string;
  serviceCategories: string[];
  drones: Drone[];
  avatar: string;
}

// ─── Mock Requests ───────────────────────────────────────────────────────────

export const mockRequests: ServiceRequest[] = [
  {
    id: "10425",
    service: "Aerial Photography",
    customer: "Deya Hamdan Albtoosh",
    location: "Main St, Amman",
    city: "Jordan",
    date: "April 25, 2026",
    time: "11:00 AM - 12:00 PM",
    status: "Pending",
    estimatedCost: "55 JD",
    provider: "Sky Vision",
    drone: "DJI Matrice 300 RTK",
    pilot: "Tarek Hussein",
    missionPurpose:
      "Conduct aerial photography and video documentation for a construction site to support project progress reporting and marketing materials.",
    altitude: "50 - 100 meters",
    requirements: ["High altitude", "Thermal imaging"],
    mapImage: "/images/maps/amman_map_preview.png",
    customerEmail: "deya@example.com",
    customerPhone: "+962 79 123 4567",
  },
  {
    id: "10407",
    service: "Inspection",
    customer: "Faisal Nour",
    location: "Industrial Area, Zarqa",
    city: "Jordan",
    date: "April 22, 2026",
    time: "9:00 AM - 10:30 AM",
    status: "Approved",
    estimatedCost: "120 JD",
    provider: "DroneTech",
    drone: "DJI Mavic 3 Classic",
    pilot: "Ahmad Saleh",
    missionPurpose:
      "Inspect industrial facility rooftops for structural damage and heat leaks using thermal imaging.",
    altitude: "30 - 60 meters",
    requirements: ["Thermal imaging", "Close-range inspection"],
    mapImage: "/images/maps/map_placeholder.png",
    customerEmail: "faisal@example.com",
    customerPhone: "+962 78 987 6543",
  },
  {
    id: "10389",
    service: "Survey & Mapping",
    customer: "Lina Haddad",
    location: "Downtown, Irbid",
    city: "Jordan",
    date: "April 18, 2026",
    time: "8:00 AM - 11:00 AM",
    status: "Rejected",
    estimatedCost: "200 JD",
    provider: "SkyEyes",
    drone: "DJI Phantom 4 RTK",
    pilot: "Omar Khaled",
    missionPurpose:
      "Perform topographic survey and 3D mapping for urban planning project.",
    altitude: "80 - 120 meters",
    requirements: ["RTK precision", "3D mapping"],
    mapImage: "/images/maps/irbid_map_preview.png",
    customerEmail: "lina@example.com",
    customerPhone: "+962 77 555 1234",
  },
  {
    id: "10330",
    service: "Pesticide Spraying",
    customer: "Saeed Al-Farsi",
    location: "Green Valley Farm, Madaba",
    city: "Jordan",
    date: "April 12, 2026",
    time: "6:00 AM - 8:00 AM",
    status: "In Progress",
    estimatedCost: "180 JD",
    provider: "AgriAir",
    drone: "DJI Matrice 300 RTK",
    pilot: "Tarek Hussein",
    missionPurpose:
      "Apply precision pesticide spraying across 15 hectares of farmland.",
    altitude: "5 - 15 meters",
    requirements: ["Low altitude", "Spray system", "Early morning"],
    mapImage: "/images/maps/map_placeholder.png",
    customerEmail: "saeed@example.com",
    customerPhone: "+962 79 888 9012",
  },
  {
    id: "1010",
    service: "Graduation Photography",
    customer: "Rami Al-Khatib",
    location: "Yarmouk University, Irbid",
    city: "Jordan",
    date: "March 28, 2026",
    time: "3:00 PM - 5:00 PM",
    status: "Completed",
    estimatedCost: "75 JD",
    provider: "Sky Vision",
    drone: "DJI Mavic 3 Classic",
    pilot: "Ahmad Saleh",
    missionPurpose:
      "Capture aerial footage and photos of graduation ceremony at Yarmouk University campus.",
    altitude: "20 - 50 meters",
    requirements: ["4K video", "Live streaming"],
    mapImage: "/images/maps/irbid_map_preview.png",
    customerEmail: "rami@example.com",
    customerPhone: "+962 78 111 2233",
  },
];

// ─── Mock Drones ─────────────────────────────────────────────────────────────

export const mockDrones: Drone[] = [
  {
    id: "D001",
    name: "DJI Matrice 300 RTK",
    model: "Matrice 300",
    image: "/images/drones/dji_matrice_300.png",
    status: "In Mission",
  },
  {
    id: "D002",
    name: "DJI Mavic 3 Classic",
    model: "Mavic 3",
    image: "/images/drones/dji_mavic_3.png",
    status: "Available",
  },
  {
    id: "D003",
    name: "DJI Phantom 4 RTK",
    model: "Phantom 4",
    image: "/images/drones/drone_placeholder.png",
    status: "Maintenance",
  },
];

// ─── Mock Pilots ─────────────────────────────────────────────────────────────

export const mockPilots: Pilot[] = [
  {
    id: "P001",
    name: "Tarek Hussein",
    avatar: "/images/avatars/pilot_tarek.png",
    license: "JCAA-DPL-2024-0147",
    status: "On Mission",
  },
  {
    id: "P002",
    name: "Ahmad Saleh",
    avatar: "/images/avatars/company_avatar.png",
    license: "JCAA-DPL-2024-0203",
    status: "Available",
  },
  {
    id: "P003",
    name: "Omar Khaled",
    avatar: "/images/avatars/company_avatar.png",
    license: "JCAA-DPL-2024-0089",
    status: "Off Duty",
  },
];

// ─── Mock Missions ───────────────────────────────────────────────────────────

export const mockMissions: Mission[] = [
  {
    id: "M001",
    requestId: "10330",
    service: "Pesticide Spraying",
    customer: "Saeed Al-Farsi",
    location: "Green Valley Farm, Madaba",
    drone: "DJI Matrice 300 RTK",
    pilot: "Tarek Hussein",
    status: "In Progress",
    date: "April 12, 2026",
    time: "6:00 AM - 8:00 AM",
    nextAction: "Monitor progress",
  },
  {
    id: "M002",
    requestId: "10407",
    service: "Inspection",
    customer: "Faisal Nour",
    location: "Industrial Area, Zarqa",
    drone: "DJI Mavic 3 Classic",
    pilot: "Ahmad Saleh",
    status: "Scheduled",
    date: "April 22, 2026",
    time: "9:00 AM - 10:30 AM",
    nextAction: "Prepare equipment",
  },
  {
    id: "M003",
    requestId: "1010",
    service: "Graduation Photography",
    customer: "Rami Al-Khatib",
    location: "Yarmouk University, Irbid",
    drone: "DJI Mavic 3 Classic",
    pilot: "Ahmad Saleh",
    status: "Completed",
    date: "March 28, 2026",
    time: "3:00 PM - 5:00 PM",
    nextAction: "Upload results",
  },
];

// ─── Mock Payments ───────────────────────────────────────────────────────────

export const mockPayments: Payment[] = [
  {
    id: "PAY-001",
    requestId: "1010",
    customer: "Rami Al-Khatib",
    service: "Graduation Photography",
    amount: "75 JD",
    date: "March 30, 2026",
    status: "Paid",
    method: "Bank Transfer",
  },
  {
    id: "PAY-002",
    requestId: "10425",
    customer: "Deya Hamdan Albtoosh",
    service: "Aerial Photography",
    amount: "55 JD",
    date: "April 25, 2026",
    status: "Pending",
    method: "Credit Card",
  },
  {
    id: "PAY-003",
    requestId: "10407",
    customer: "Faisal Nour",
    service: "Inspection",
    amount: "120 JD",
    date: "April 22, 2026",
    status: "Pending",
    method: "Bank Transfer",
  },
  {
    id: "PAY-004",
    requestId: "10330",
    customer: "Saeed Al-Farsi",
    service: "Pesticide Spraying",
    amount: "180 JD",
    date: "April 14, 2026",
    status: "Paid",
    method: "Cash",
  },
  {
    id: "PAY-005",
    requestId: "10389",
    customer: "Lina Haddad",
    service: "Survey & Mapping",
    amount: "200 JD",
    date: "April 18, 2026",
    status: "Refunded",
    method: "Credit Card",
  },
];

// ─── Mock Company Profile ────────────────────────────────────────────────────

export const mockCompanyProfile: CompanyProfile = {
  name: "Sky Vision",
  licenseNumber: "JCAA-DSP-2024-0042",
  email: "ops@skyvision.jo",
  phone: "+962 6 555 0042",
  address: "King Abdullah II St, Amman, Jordan",
  serviceCategories: [
    "Aerial Photography",
    "Inspection",
    "Survey & Mapping",
    "Graduation Photography",
  ],
  drones: mockDrones,
  avatar: "/images/avatars/company_avatar.png",
};

// ─── KPI Data ────────────────────────────────────────────────────────────────

export const kpiData = {
  newRequests: 8,
  activeMissions: 3,
  completed: 27,
  revenue: "4,250 JD",
};

// ─── Status Distribution (for charts) ────────────────────────────────────────

export const statusDistribution = [
  { name: "Pending", value: 8, color: "#EAB308" },
  { name: "Approved", value: 5, color: "#22C55E" },
  { name: "In Progress", value: 3, color: "#A855F7" },
  { name: "Completed", value: 27, color: "#64748B" },
  { name: "Rejected", value: 2, color: "#EF4444" },
];
