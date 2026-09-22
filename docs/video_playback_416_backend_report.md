# Video Playback Failure: HTTP 416 From Stream Endpoint

## Summary

The Flutter app successfully requests a signed playback URL for video `1`, but ExoPlayer cannot play the returned MP4 stream because the Laravel stream endpoint responds with HTTP `416 Range Not Satisfiable`.

This is likely a backend range-response issue, not an app authorization issue.

## Affected Endpoint

```http
POST /api/v1/videos/1/playback-url
GET  /api/v1/videos/1/stream?expires=...&signature=...
```

Host:

```text
https://elder-brothers.mustafafares.com
```

## Playback Authorization Response

The app receives a successful playback authorization:

```json
{
  "success": true,
  "code": "PLAYBACK_AUTHORIZED",
  "data": {
    "video_id": 1,
    "playback_url": "https://elder-brothers.mustafafares.com/api/v1/videos/1/stream?expires=1785499203&signature=311f7581794b44a81e5ddd48710003d0e1975a5309268dfdcb3e9b242443e3ed",
    "stream_url": "https://elder-brothers.mustafafares.com/api/v1/videos/1/stream?expires=1785499203&signature=311f7581794b44a81e5ddd48710003d0e1975a5309268dfdcb3e9b242443e3ed",
    "format": "mp4",
    "storage": "private_local",
    "supports_range": true,
    "expires_at": "2026-07-31T12:00:03+00:00",
    "duration_seconds": 2,
    "headers": {
      "Accept-Ranges": "bytes"
    }
  }
}
```

## Player Error

ExoPlayer initializes correctly, then fails while loading the source:

```text
E/ExoPlayerImplInternal: Playback error
androidx.media3.exoplayer.ExoPlaybackException: Source error
Caused by: androidx.media3.datasource.HttpDataSource$InvalidResponseCodeException: Response code: 416
```

HTTP `416` means the server rejected the byte range requested by the video player.

## Why This Breaks Playback

MP4 players normally make HTTP range requests, for example:

```http
Range: bytes=0-
Range: bytes=12345-
```

The stream endpoint reports:

```json
"supports_range": true
```

and sends:

```text
Accept-Ranges: bytes
```

So the endpoint must handle valid range requests and return `206 Partial Content` with correct headers. If it returns `416`, ExoPlayer treats the source as unplayable.

## What To Check In Laravel

Please inspect the implementation of:

```text
/api/v1/videos/{video}/stream
```

Check these items:

1. Log the incoming `Range` header from ExoPlayer.
2. Log the resolved local/private video file path.
3. Log the actual file size in bytes using `filesize()` or Laravel Storage metadata.
4. Confirm the file exists and is not empty.
5. Confirm the range parser handles open-ended ranges such as `bytes=0-` and `bytes=12345-`.
6. Confirm the endpoint returns `206 Partial Content` for valid ranges.
7. Confirm `Content-Range` uses the exact format:

```http
Content-Range: bytes START-END/TOTAL_SIZE
```

8. Confirm `Content-Length` equals the number of bytes actually returned.
9. Only return `416` when the requested start byte is greater than or equal to the actual file size.
10. If range streaming is not supported, do not return `supports_range: true` or `Accept-Ranges: bytes`.

## Expected Responses

For a normal full/open-ended range:

```http
GET /api/v1/videos/1/stream?... 
Range: bytes=0-
```

Expected:

```http
HTTP/1.1 206 Partial Content
Accept-Ranges: bytes
Content-Type: video/mp4
Content-Length: TOTAL_SIZE
Content-Range: bytes 0-(TOTAL_SIZE - 1)/TOTAL_SIZE
```

For a range starting in the middle:

```http
Range: bytes=12345-
```

Expected:

```http
HTTP/1.1 206 Partial Content
Accept-Ranges: bytes
Content-Type: video/mp4
Content-Length: TOTAL_SIZE - 12345
Content-Range: bytes 12345-(TOTAL_SIZE - 1)/TOTAL_SIZE
```

For an invalid range:

```http
Range: bytes=999999999-
```

Expected only if `999999999 >= TOTAL_SIZE`:

```http
HTTP/1.1 416 Range Not Satisfiable
Content-Range: bytes */TOTAL_SIZE
```

## Important Note

The signed playback URL itself is being generated successfully. If this were an authorization/signature problem, the expected failure would usually be `401`, `403`, or `404`, not `416`.

The main issue appears to be the stream endpoint's byte-range handling or file-size calculation.
