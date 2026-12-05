select * from CovidDeaths where continent is not null order by 3,4

--select * from CovidVaccinations order by 3,4

select location, date, total_cases, new_cases, total_deaths, population from CovidDeaths order by 1,2

-- looking at total cases vs total deaths
--shows the likelihood of dying in the country
select location, date, total_cases, total_deaths,
(cast(total_deaths as float)/cast(total_cases as float))*100 as 
death_percentage from CovidDeaths where location like '%states%' order by 1,2

--looking at the total cases vs population
select location, date, total_cases,population,
(cast(total_cases as float)/cast(population as float))*100 as 
population_percentage from CovidDeaths where location like 'Asia' order by 1,2

--looking at countries with highest infection rate compared to population
select location, date, max(total_cases) as highestInfectionRate,population,
max((cast(total_cases as float)/cast(population as float)))*100 as 
PercentPopulTionInfected from CovidDeaths 
group by  location, population, date
order by PercentPopulTionInfected desc;

--showing countries with highest deaths
select location,max(total_deaths) as TotalDeathCount
from CovidDeaths 
where continent is not null
group by  location
order by TotalDeathCount desc;

--break down by continent
select location,max(total_deaths) as TotalDeathCount
from CovidDeaths 
where continent is null
group by  location
order by TotalDeathCount desc;

--showing continents with highest death count per population
select continent ,max(total_deaths) as TotalDeathCount
from CovidDeaths 
where continent is not null
group by  continent
order by TotalDeathCount desc;



--