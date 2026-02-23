## Creating the rails application

```sh
rails new the-weather-forecast-app --skip-active-record --skip-javascript
```

- We skip `ActiveRecord` because we won't need database persistence;
- We skip _javascript_ due to the use of the `react_on_rails` gem (see [`react_on_rails/README.md`](https://github.com/shakacode/react_on_rails/blob/master/README.md));

## `react-rails` installation

```sh
bundle add react_on_rails --strict
rails g react_on_rails:install
```

## Generating the `HomeController`

```sh
rails g controller home index
```

## Generating the `ForecastController`

```sh
rails g controller forecast index
```

## Generating the `ForecastSearch` component.

```sh
rails g react:component ForecastSearch
```

## Open-Meteo API

This is the API from which we fetch the forecast data.

- https://open-meteo.com/en/docs


## ToDo

- [x] Service to get the coordinate of a place and fetch its forecast data;
- [x] Endpoint that will call the service and return the forecast data to the front-end;
- [ ] Components through which the user will search and see the forecast data;
- [ ] Cache!;
- [ ] Adjust the unit tests;
