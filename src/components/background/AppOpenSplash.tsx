import React from 'react';
import { StyleSheet, View } from 'react-native';

import { useNoxSetting } from '@stores/useApp';

enum SplashType {
  Image = 'image',
  Video = 'video',
  Tanaka = 'tanaka',
}

type SplashArray = [SplashType, () => unknown][];

// The splash images are kept only so the splash gallery in Settings can still
// preview them; the open splash itself is disabled in this build (no ad).
export const imageSplashes: SplashArray = [
  [SplashType.Image, () => require('@assets/splash/steria2.jpg')],
  [SplashType.Image, () => require('@assets/splash/nox-3d.jpg')],
  [SplashType.Image, () => require('@assets/splash/nox-3d-2024.jpg')],
];

interface Props {
  setIsSplashReady: (v: boolean) => void;
}

export default function AppOpenSplashView({ setIsSplashReady }: Props) {
  const backgroundColor = useNoxSetting(
    state => state.playerStyle.colors.background,
  );
  // No splash content: unblock the app gate immediately on mount.
  React.useEffect(() => {
    setIsSplashReady(true);
  }, [setIsSplashReady]);
  // A full-screen themed background so the brief player-init frame is not white.
  return <View style={[StyleSheet.absoluteFill, { backgroundColor }]} />;
}
