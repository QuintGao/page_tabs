export type PageHoverCallback = (isHover: boolean) => void;
export type PageIndexCallback = (index: number, isEnd: boolean) => void;
export type PageScrollCallback = (from: number, to: number, ratio: number) => void;

export class PageListener {
  hoverListeners: Array<PageHoverCallback> = [];
  indexListeners: Array<PageIndexCallback> = [];
  scrollListeners: Array<PageScrollCallback> = [];

  addOnHoverChangeListener(callback: PageHoverCallback) {
    addListener(this.hoverListeners, callback);
  }

  removeOnHoverChangeListener(callback: PageHoverCallback) {
    removeListener(this.hoverListeners, callback);
  }

  addOnIndexChangeListener(callback: PageIndexCallback) {
    addListener(this.indexListeners, callback);
  }

  removeOnIndexChangeListener(callback: PageIndexCallback) {
    removeListener(this.indexListeners, callback);
  }

  addOnScrollListener(callback: PageScrollCallback) {
    addListener(this.scrollListeners, callback);
  }

  removeOnScrollListener(callback: PageScrollCallback) {
    removeListener(this.scrollListeners, callback);
  }
}

export function addListener(listeners: Function[], func: Function) {
  if (!listeners.includes(func)) {
    listeners.push(func);
  }
}

export function removeListener(listeners: Function[], func: Function) {
  const index = listeners.indexOf(func);
  if (index >= 0) {
    listeners.splice(index, 1);
  }
}

export function handleListener(listeners?: Function[], ...args: ESObject[]) {
  if (!listeners) return;
  if (listeners.length <= 0) return;
  listeners.forEach((callback) => {
    try {
      callback(...args);
    } catch (e) {
      console.log('handle listener error', JSON.stringify(e));
    }
  })
}