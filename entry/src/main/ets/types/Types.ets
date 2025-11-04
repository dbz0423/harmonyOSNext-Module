@Observed
export class TabListItem {
  @Track label: string = ''
  @Track icon: Resource = $r('app.media.logo')
  @Track selectedIcon: Resource = $r('app.media.logo')
  @Track component: WrappedBuilder<[]> = {
    builder: (): void => {
      throw new Error("Function not implemented.")
    }
  }
}