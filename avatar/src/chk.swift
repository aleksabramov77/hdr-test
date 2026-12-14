import ImageIO
import Foundation
for f in CommandLine.arguments.dropFirst() {
  let s = CGImageSourceCreateWithURL(URL(fileURLWithPath: f) as CFURL, nil)!
  var found: [String] = []
  for t in [kCGImageAuxiliaryDataTypeHDRGainMap, kCGImageAuxiliaryDataTypeISOGainMap] {
    if CGImageSourceCopyAuxiliaryDataInfoAtIndex(s, 0, t) != nil { found.append(t as String) }
  }
  print(f, found.isEmpty ? "NO gain map" : found.joined(separator: ","))
}
