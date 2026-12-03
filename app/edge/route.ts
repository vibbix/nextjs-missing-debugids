export const runtime = 'edge'

export function GET() {
  throw new Error('thrown from an edge route')
}
