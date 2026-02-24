import { create } from 'zustand';

interface PlayerState {
  currentTourId: string | null;
  currentSpotIndex: number;
  isPlaying: boolean;
  setTour: (tourId: string) => void;
  setSpotIndex: (index: number) => void;
  togglePlaying: () => void;
}

export const usePlayerStore = create<PlayerState>((set) => ({
  currentTourId: null,
  currentSpotIndex: 0,
  isPlaying: false,
  setTour: (tourId) => set({ currentTourId: tourId, currentSpotIndex: 0, isPlaying: false }),
  setSpotIndex: (index) => set({ currentSpotIndex: index }),
  togglePlaying: () => set((state) => ({ isPlaying: !state.isPlaying })),
}));
