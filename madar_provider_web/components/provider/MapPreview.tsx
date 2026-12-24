import Image from "next/image";
import { MapPin } from "lucide-react";

interface MapPreviewProps {
  src: string;
  location: string;
}

export default function MapPreview({ src, location }: MapPreviewProps) {
  return (
    <div className="relative rounded-2xl overflow-hidden border border-border group">
      <Image
        src={src}
        alt={`Map of ${location}`}
        width={600}
        height={300}
        className="w-full h-48 object-cover group-hover:scale-105 transition-transform duration-500"
      />
      <div className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-navy/80 to-transparent p-4">
        <div className="flex items-center gap-2 text-white">
          <MapPin className="w-4 h-4" />
          <span className="text-sm font-medium">{location}</span>
        </div>
      </div>
    </div>
  );
}
