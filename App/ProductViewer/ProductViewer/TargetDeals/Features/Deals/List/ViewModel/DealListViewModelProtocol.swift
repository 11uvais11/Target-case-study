protocol DealListViewModelProtocol: LoadableViewModel, RoutableViewModel where StateType == [Deal], RouteType == DealListRoute {
    var deals: [DealCellPresentable] { get }
    func loadData()
    func selectDeal(_ deal: Deal)
    func deal(for id: Int) -> Deal?
}

