import React, { useEffect, useRef, useState } from "react";

const ForecastSearch = (props) => {
  const termInput = useRef(null);
  const [data, setData] = useState({});
  const [loading, setLoading] = useState(false);
  const timezone = Intl.DateTimeFormat().resolvedOptions().timeZone;

  const formatTime = (unixtime) => {
    const date = new Date(unixtime * 1000);

    return date.toLocaleTimeString(navigator.language, {
      hour: '2-digit',
      minute: '2-digit'
    });
  };

  const getDate = () => {
    const firstItem = Object.entries(data.temperature_by_time)[0];

    if(firstItem)
      return (new Date(firstItem[0] * 1000)).toLocaleDateString();
    else
      return null;
  };

  const triggerSearch = () => setLoading(true);

  const fetchForecastData = () => {
    if(loading === true) {
      fetch(`/forecast.json?term=${termInput.current.value}&timezone=${timezone}`)
        .then(response => response.json())
        .then(json => setData(json || {}));
    }
  }

  useEffect(fetchForecastData, [loading]);
  useEffect(() => setLoading(false), [data]);

  return <div>
    <div>
      <input ref={termInput} type='text' name='term' />
      <input type='submit' value='Search' onClick={triggerSearch} />
      { loading && 'loading...' }
    </div>
    <div>
      {
        data.temperature_by_time ? (
          <>
            {getDate()}
            <div>
              {
                Object.entries(data.temperature_by_time).map((item) => (
                  <div key={item[0]}>
                    <div>{formatTime(item[0])}</div>
                    <div>{item[1]}{data.temperature_unit}</div>
                  </div>
                ))
              }
            </div>
          </>
        ) : 'No data.'
      }
    </div>
  </div>;
}

export default ForecastSearch;
