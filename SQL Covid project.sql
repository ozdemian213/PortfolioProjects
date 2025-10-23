
Select * 
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
Where continent is not null
order by 3,4

--Select * 
--From PortfolioProject..CovidVaccinations
--order by 3,4

--Select Data that we are going to be using

Select Location ,date, total_cases, new_cases, total_deaths, population
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
order by 1,2


-- Looking at Total Cases vs Total Deaths
-- Shows likelihood of dying if you contract covid in your country
Select Location ,date, total_cases, total_deaths,(total_deaths/total_cases)*100 as DeathPercentage
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
Where location like '%states%'
order by 1,2



-- Looking at Total Cases vs Population
-- Shows what percent of the Population got Covid

Select Location ,date,Population, total_cases,(total_cases/population)*100 as PercentPopluationInfected
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
--Where location like '%states%'
order by 1,2


--Looking at Countries with Highest Infection Rate compared to Popluation

Select Location,Population, MAX(total_cases) as HighestInfectionCount,Max((total_cases/population))*100 as PercentPopluationInfected
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
--Where location like '%states%'
Group by Location, Population
order by PercentPopluationInfected desc


-- Showing Countries with Highest Death Count Per Population

Select Location,MAX(cast(Total_deaths as int)) as TotalDeathCount
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
--Where location like '%states%'
Where continent is not null
Group by Location
order by TotalDeathCount desc



-- Let's Break Things Down By Continent

-- Showing continents with the highest death count per population


Select continent,MAX(cast(Total_deaths as int)) as TotalDeathCount
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
--Where location like '%states%'
Where continent is not null
Group by continent
order by TotalDeathCount desc




-- GLOBAL NUMBERS

Select Sum(new_cases) as total_cases, SUM(cast(new_deaths as int)) as total_deaths,SUM(cast(new_deaths as int))/SUM(new_Cases)* 100 as DeathPercentage
From PortfolioProject..CovidDeaths$_xlnm#_FilterDatabase
--Where location like '%states%'
where continent is not null
--Group by date 
order by 1,2


Select*
From PortfolioProject..CovidVaccinations
