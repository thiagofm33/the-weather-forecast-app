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
      if(termInput.current.value.match(/^\s*$/) == 0) {
        return setLoading(false);
      }

      fetch(`/forecast.json?term=${termInput.current.value}&timezone=${timezone}`)
        .then(response => response.json())
        .then(json => setData(json || {}));
    }
  }

  useEffect(fetchForecastData, [loading]);
  useEffect(() => setLoading(false), [data]);

  return <div className="flex-row mx-16 p-16 bg-white mt-8 rounded-xl">
    <h1 className="text-xl font-semibold mb-4">Temperature Throughout the Day</h1>
    <div className='flex items-center'>
      <div className='flex border border-2 border-blue-600 rounded-md mr-4 min-w-[480px]'>
        <input
          ref={termInput}
          type='text'
          name='term'
          className='border-none outline-none p-2 rounded-md flex-1'
          placeholder='Type the name of a city, estate and/or country'
        />
        <input
          type='submit'
          value='Search'
          onClick={triggerSearch}
          className='py-2 px-4 bg-blue-600 hover:bg-blue-500 hover:cursor-pointer text-white ml-auto'
        />
      </div>
      {
        loading && (
          <span className='loader ml-auto'></span>
        )
      }
    </div>
    <div>
      {
        data.temperature_by_time ? (
          <>
            <h2 className="text-right text-xl font-semibold py-4 text-blue-600">{getDate()}</h2>
            <div className='grid grid-cols-6 gap-4'>
              {
                Object.entries(data.temperature_by_time).map((item) => (
                  <div key={item[0]} className='rounded-lg flex-row text-center py-4 bg-gray-50 border border-1 border-gray-100 shadow-md'>
                    <div>{formatTime(item[0])}</div>
                    <div>{item[1]}{data.temperature_unit}</div>
                  </div>
                ))
              }
            </div>
          </>
        ) : (
          <div className="mt-4">
            No data.
          </div>
        )
      }
    </div>
  </div>;
}

export default ForecastSearch;
