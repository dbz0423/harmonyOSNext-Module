import { RouterMap, RouterModule } from 'basic'

@Entry
@ComponentV2
struct Index {
  navStack: NavPathStack = RouterModule.getStack();

  aboutToAppear(): void {
    setTimeout(() => {
      RouterModule.replace(RouterMap.LAUNCH_PAGE)
    }, 1000)
  }

  build() {
    Navigation(this.navStack) {
    }
    .hideTitleBar(true)
    .hideNavBar(true)
    .mode(NavigationMode.Stack)
    .backgroundColor("#ffb1b1b1")
    .height("100%")
    .width("100%")
  }
}