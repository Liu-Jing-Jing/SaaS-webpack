import React, { useState, useEffect } from 'react';

const Number = ({ min, max, step = 1, value = 0, title, readonly = false, description, width, type = 'normal', onChange }) => {
  const [internalValue, setInternalValue] = useState(value);

  useEffect(() => {
    setInternalValue(value);
  }, [value]);

  const disabled_min = !min ? false : internalValue <= min;
  const disabled_max = !max ? false : internalValue >= max;

  const handleValueChange = (newValue) => {
    let parsedValue = parseInt(newValue) || 0;
    
    // Apply min/max constraints
    if (min !== undefined && parsedValue < min) {
      parsedValue = min;
    }
    if (max !== undefined && parsedValue > max) {
      parsedValue = max;
    }
    
    setInternalValue(parsedValue);
    if (onChange) {
      onChange(parsedValue);
    }
  };

  const add = () => {
    if (!disabled_max) {
      const newValue = internalValue + step;
      handleValueChange(newValue.toString());
    }
  };

  const sub = () => {
    if (!disabled_min) {
      const newValue = internalValue - step;
      handleValueChange(newValue.toString());
    }
  };

  const handleInputChange = (e) => {
    handleValueChange(e.target.value);
  };

  return (
    <div>
      {description && (
        <div className="weui_cells_title">{description || '测试'}</div>
      )}
      
      {type !== 'inline' ? (
        <div className="weui_cells">
          <div className="weui_cell">
            <div className="weui_cell_bd weui_cell_primary">
              <p>{title}</p>
            </div>
            {!readonly ? (
              <div className="weui_cell_ft">
                <a 
                  onClick={sub} 
                  className={`number-selector ${disabled_min ? 'number-disabled' : ''}`}
                >
                  -
                </a>
                <input
                  type="number"
                  value={internalValue}
                  onChange={handleInputChange}
                  className="number-input"
                  style={{ width: `${width}px` }}
                />
                <a 
                  onClick={add} 
                  className={`number-selector ${disabled_max ? 'number-disabled' : ''}`}
                >
                  +
                </a>
              </div>
            ) : (
              <div className="weui_cell_ft">
                {internalValue}
              </div>
            )}
          </div>
        </div>
      ) : (
        <div className="weui_cell">
          <div className="weui_cell_bd weui_cell_primary">
            <p>{title}</p>
          </div>
          {!readonly ? (
            <div className="weui_cell_ft">
              <a 
                onClick={sub} 
                className={`number-selector ${disabled_min ? 'number-disabled' : ''}`}
              >
                -
              </a>
              <input
                type="number"
                value={internalValue}
                onChange={handleInputChange}
                className="number-input"
                style={{ width: `${width}px` }}
              />
              <a 
                onClick={add} 
                className={`number-selector ${disabled_max ? 'number-disabled' : ''}`}
              >
                +
              </a>
            </div>
          ) : (
            <div className="weui_cell_ft">
              {internalValue}
            </div>
          )}
        </div>
      )}
    </div>
  );
};

export default Number;