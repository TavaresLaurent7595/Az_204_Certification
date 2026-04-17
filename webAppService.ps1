$resourceGroupName = "pwResourceGroup"
$location = "Canada east"
$mesTags = @{
    Department = "IT"
    Project    = "WebAppService"
    Owner      = "laurent Tavares"
}
$plan = "pwAppServicePlan"
$acr = "pwContainerRegistry"

New-AzAppServicePlan -Name $plan -ResourceGroupName $resourceGroupName -Location $location -Tier "Standard" -WorkerSize "Small" -Tag $mesTags -Linux
# New-AzResourceGroup -Name $resourceGroupName -Location $location -Tag $mesTags

# New-AzContainerRegistry -Name $acr -ResourceGroupName $resourceGroupName -Location $location -Sku "Basic" -Tag $mesTags -EnableAdminUser -kin
# Remove-AzAppServicePlan -Name $plan -ResourceGroupName $resourceGroupName