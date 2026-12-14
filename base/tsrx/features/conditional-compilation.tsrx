// TSRX evaluates `import.meta.env.platform` at compile time to prune inactive branches.
interface TsrxPlatformFlags {
  readonly web: boolean
  readonly ios: boolean
  readonly android: boolean
  readonly windows?: boolean
}

declare global {
  interface ImportMeta {
    readonly env: { readonly platform: TsrxPlatformFlags }
  }
}

export function platform_sep(): string {
  if (import.meta.env.platform.windows) {
    return '\\'
  }
  return '/'
}

export function PlatformNotice() @{
  <>
    @if (import.meta.env.platform.web) {
      <span>{'Unix/Web separator: ' + platform_sep()}</span>
    } @else {
      <span>{'Native separator: ' + platform_sep()}</span>
    }
  </>
}
