# Changelog

All notable changes to Luroka are documented here.

## 1.4.3

- Use the Luroka launcher icon on all supported devices. The alternate icon picker has been retired.
- Open Source Code & Licensing in About for upstream credits, an offline GPLv3 copy, third-party notices and source links. On TV, scan links with a phone.
- Use `luroka://` for playback, Live TV and Watch Together. Recreate shortcuts using the retired scheme.

## 1.4.2

- Preview the Kids carousel and Afterglow scenes on TV before saving your choice.
- See the selected Kids scene when switching profiles.
- Navigate between the featured title and Home shelves with fewer remote presses on TV.

## 1.4.1

- Explore Kids Worlds with illustrated collections, choose a Home atmosphere and vote together on a movie for family night.
- Pick a profile from the new illustrated Kids profile screen. Parents can review age ratings and open family guides from Kids settings.
- Preview Home layouts and customize the spotlight on tablets. On TV, browse shelves with clearer focus and more predictable remote navigation.
- Switch between library and Seerr search without retyping your query. Improved browsing in Discover and Favorites and updated translations.

## 1.4.0

- Personalize Home shelves, choose from eight free themes and set poster sizes independently for Home, Libraries, Favorites, Discover and Studios.
- See Emby descriptions while ratings load. Visible posters now share rating requests to reduce server traffic.
- Play YouTube trailers inside Luroka on Apple TV. Redesigned controls include ten-second skips and a confirmation before leaving a trailer on TV.
- Search across libraries from Discover on TV and return to the same browsing position. Improved remote navigation and source switching on smaller screens.
- Get availability alerts automatically after a successful Seerr request. Select the alert again to opt out.

## 1.3.3

- Studio now guides you through sign-in, profile creation, library selection and personalization on phones, tablets and TVs.
- Choose Jellyfin or Emby on TV and your phone opens the matching setup after scanning the QR code.
- Add a profile with an optional PIN, choose an avatar, and connect or borrow a server. Once setup is complete, switch profiles or stay on the current one.
- Preview layout choices with the TV remote before saving. Improved keyboard handling, focus navigation and translated layouts across 23 languages.

## 1.3.2

- The new Studio icon includes light and dark appearances on iPhone and iPad, updated TV artwork and matching previews in Settings. Existing alternate icons are still available.
- See whether a Seerr request is pending or already being monitored. Choose **Notify me when available** to follow a title privately from your profile.
- In **Recently Added → View All**, posters show the latest episode number or a range for consecutive episodes released together.
- On TV, try the Refined Classic controls, chapter previews, and Adaptive, Cinematic, or Minimal pause screens. You can also turn the pause screen off.
- Browse updated Home and Studios headings on phones and tablets.

## 1.2.7

- Pin MDBList shelves to Home, Discover, or both for each profile. Public and IMDb-linked lists are available through MDBList.
- Browse Seerr requests in **My Requests** and find newly available favorites and requests in **Ready to watch**. On TV, use the bell; on Android and iPhone, opt in to notifications.
- Unavailable titles use the library detail layout, with **Request** as the primary action when available.
- On TV, Settings has searchable Simple and Advanced views, live previews, and a simpler TMDb setup. Home previews are brighter, and clipped poster captions scroll on focus.
- Cast portraits are larger and show the full credit on focus. Chapters without thumbnails use compact title-and-time tiles, and the profile-picture gallery's focus ring follows the portrait.
- Upload subtitles from a phone while watching on TV, and reuse the last selected subtitle language.

## 1.0.0

### Added

- Cinematic home with artwork-led discovery, spotlight rotation, and personalized shelves
- Multi-server support — connect Plex, Jellyfin, and Emby side by side
- Screen time — viewing statistics with daily/weekly/monthly charts, streaks, and session history
- Watch Together — synchronized group viewing with room codes
- Kids profiles — parental controls, PIN protection, age gates, safe libraries, and a dedicated kids home
- Live preview in appearance settings — see changes before you commit
- Household management — profiles, per-person connections, and shared/server-side viewing
- Awards & festivals catalog — Oscar winners, BAFTA, Cannes, Emmy, Sundance selections
- Studio collections — browse movies and series by studio
- Person spotlight — filmography pages with posters and biography
- Advanced library filters — blacklist/whitelist per tracker, per library
- Companion remote — phone as remote control for your TV
- Discord Rich Presence integration
- Full Croatian translation
- Full Japanese translation
- Intro and credits skip with auto-detection
- Offline downloads with quality picker and transcoding support
- Live TV with DVR recording management
- Picture-in-Picture on mobile and desktop
- Ambient lighting synced to on-screen content
- Extended library filters per tracker service
- Multi-version playback with per-version file details

### Changed

- Unified settings architecture across mobile and TV with live preview
- Streaming quality naming clarified — "Original" as the default
- Force TV mode now uses a countdown confirmation to prevent accidental lockout
- TV screen margins default to 0% with an inline explanation

### Removed

- Legacy classic home design (replaced by cinematic home)
- Snackbars — success is silent, failures show as dialogs
- Issue-number comments from the upstream codebase
