import React, { useState, useEffect } from 'react';

const Checklist = ({ title, required = true, options, value = [], max, fill_mode = false, random_order = false, onChange }) => {
  const [selectedValues, setSelectedValues] = useState(value);
  const [uuid] = useState(Math.random().toString(36).substring(3, 8));
  const [min, setMin] = useState(required ? 1 : 0);

  useEffect(() => {
    const total = fill_mode ? options.length + 1 : options.length;
    let calculatedMax = max || total;
    
    if (max && max > total) {
      calculatedMax = total;
    }

    let calculatedMin = required ? 1 : 0;
    
    if (!required) {
      calculatedMin = 0;
    }

    if (min) {
      if (min < 0) {
        calculatedMin = 1;
      }
      if (min >= total) {
        calculatedMin = total;
      }
    } else {
      calculatedMin = required ? 1 : 0;
    }

    setMin(calculatedMin);
  }, [required, max, fill_mode, options, min]);

  useEffect(() => {
    if (random_order) {
      // Simple shuffle implementation
      const shuffled = [...options].sort(() => Math.random() - 0.5);
      // Note: In a real implementation, you might want to pass this back to parent
    }
  }, [random_order, options]);

  useEffect(() => {
    setSelectedValues(value);
  }, [value]);

  const handleCheckboxChange = (option, checked) => {
    let newValues;
    if (checked) {
      newValues = [...selectedValues, option];
    } else {
      newValues = selectedValues.filter(v => v !== option);
    }

    setSelectedValues(newValues);
    if (onChange) {
      onChange(newValues);
    }
  };

  const isValid = selectedValues.length >= min && selectedValues.length <= (max || (fill_mode ? options.length + 1 : options.length));
  const errors = [];
  
  if (selectedValues.length < min) {
    errors.push(`最少要选择${min}个哦`);
  }
  if (selectedValues.length > (max || (fill_mode ? options.length + 1 : options.length))) {
    errors.push(`最多只能选择${max || (fill_mode ? options.length + 1 : options.length)}个哦`);
  }

  return (
    <div className="wrapper">
      <div className="weui_cells_title">
        {title}
        {!isValid && errors.length > 0 && (
          <span style={{ color: '#e64340', paddingLeft: '0.3em' }}>
            {errors[0]}
          </span>
        )}
      </div>
      <div className="weui_cells weui_cells_checkbox">
        {options.map((option, index) => (
          <label
            key={index}
            className="weui_cell weui_check_label"
            htmlFor={`checkbox_${uuid}_${index}`}
          >
            <div className="weui_cell_hd">
              <input
                type="checkbox"
                className="weui_check"
                checked={selectedValues.includes(option)}
                onChange={(e) => handleCheckboxChange(option, e.target.checked)}
                id={`checkbox_${uuid}_${index}`}
              />
              <i className="weui_icon_checked"></i>
            </div>
            <div className="weui_cell_bd weui_cell_primary">
              <p>{option}</p>
            </div>
          </label>
        ))}
      </div>
    </div>
  );
};

export default Checklist;