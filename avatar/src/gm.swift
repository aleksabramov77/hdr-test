import CoreImage
import Foundation
let ctx = CIContext()
let pqCS = CGColorSpace(name: CGColorSpace.itur_2100_PQ)!
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!
let hdr = CIImage(contentsOf: URL(fileURLWithPath: "pq.png"), options: [.colorSpace: pqCS])!
let sdr = CIImage(contentsOf: URL(fileURLWithPath: "sdr.png"), options: [.colorSpace: srgb])!
let opts: [CIImageRepresentationOption: Any] = [.hdrImage: hdr, CIImageRepresentationOption(rawValue: kCGImageDestinationLossyCompressionQuality as String): 0.92]
let jpg = ctx.jpegRepresentation(of: sdr, colorSpace: srgb, options: opts)!
try! jpg.write(to: URL(fileURLWithPath: "../avatar-gainmap.jpg"))
let heic = ctx.heifRepresentation(of: sdr, format: .RGBA8, colorSpace: srgb, options: opts)!
try! heic.write(to: URL(fileURLWithPath: "../avatar-gainmap.heic"))
print("ok", jpg.count, heic.count)
