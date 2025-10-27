export class TabDataSource implements IDataSource {
  private list: number[] = [];

  constructor(list: number[]) {
    this.list = list
  }

  totalCount(): number {
    return this.list.length
  }

  getData(index: number): number {
    return this.list[index]
  }

  registerDataChangeListener(): void {}
  unregisterDataChangeListener(): void {}
}