import React, { useState, useEffect } from 'react';

const Input = ({ title, placeholder, value = '', keyboard, inline_desc, is_type, min, max, required = false, onChange, onBlur }) => {
  const [errors, setErrors] = useState({});
  const [touched, setTouched] = useState(false);
  const [forceShowError, setForceShowError] = useState(false);
  const [firstError, setFirstError] = useState('');
  const [internalValue, setInternalValue] = useState(value);

  useEffect(() => {
    setInternalValue(value);
  }, [value]);

  const getLabelWidth = () => {
    return title.replace(/[^\x00-\xff]/g, '00').length / 2 + 1;
  };

  const getPattern = () => {
    if (keyboard === 'number') {
      return '[0-9]*';
    }
    return undefined;
  };

  const validate = () => {
    const newErrors = {};
    
    if (!internalValue && !required) {
      setErrors(newErrors);
      return true;
    }

    if (!internalValue && required) {
      newErrors.required = '必填哦';
      setErrors(newErrors);
      return false;
    }

    // Type validation
    if (is_type) {
      const validatorMap = {
        'email': {
          fn: (str) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(str),
          msg: '邮箱格式'
        },
        'ip': {
          fn: (str) => /^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$/.test(str),
          msg: 'ip地址格式'
        },
        'url': {
          fn: (str) => /^https?:\/\/(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&/=]*)$/.test(str),
          msg: 'URL地址'
        },
        'china_mobile': {
          fn: (str) => /^1[3-9]\d{9}$/.test(str),
          msg: '手机号码'
        },
        'china_name': {
          fn: (str) => str.length >= 2 && str.length <= 6,
          msg: '中文姓名'
        }
      };

      const validator = validatorMap[is_type];
      if (validator) {
        const isValid = validator.fn(internalValue);
        if (!isValid) {
          newErrors.format = validator.msg + '格式不对哦~';
          setErrors(newErrors);
          return false;
        }
      }
    }

    // Min length validation
    if (min && internalValue.length < min) {
      newErrors.min = `最少应该输入${min}个字符哦`;
      setErrors(newErrors);
      return false;
    }

    // Max length validation
    if (max && internalValue.length > max) {
      newErrors.max = `最多可以输入${max}个字符哦`;
      setForceShowError(true);
      newErrors.max = `最多可以输入${max}个字符哦`;
      setErrors(newErrors);
      return false;
    }

    setErrors(newErrors);
    return true;
  };

  const handleBlur = () => {
    setTouched(true);
    const isValid = validate();
    if (onBlur) {
      onBlur(internalValue, isValid);
    }
  };

  const handleChange = (e) => {
    const newValue = e.target.value;
    setInternalValue(newValue);
    if (onChange) {
      onChange(newValue);
    }
    // Validate on change
    validate();
  };

  const getFirstError = () => {
    const errorKeys = Object.keys(errors);
    if (errorKeys.length > 0) {
      setFirstError(errors[errorKeys[0]]);
      return errors[errorKeys[0]];
    }
    return '';
  };

  useEffect(() => {
    getFirstError();
  }, [errors]);

  const isValid = Object.keys(errors).length === 0;
  const shouldShowError = (touched && !isValid) || (forceShowError && !isValid);

  return (
    <div className="weui_cell">
      <div className="weui_cell_hd">
        <label className="weui_label" style={{ width: `${getLabelWidth()}em` }}>
          {title}
        </label>
        {inline_desc && <span className="label_desc">{inline_desc}</span>}
      </div>
      <div className="weui_cell_bd weui_cell_primary">
        <input
          className="weui_input"
          type="text"
          pattern={getPattern()}
          placeholder={placeholder}
          value={internalValue}
          onChange={handleChange}
          onBlur={handleBlur}
        />
      </div>
      <div className="weui_cell_ft">
        {internalValue && (
          <Icon type="clear" onClick={() => {
            setInternalValue('');
            if (onChange) onChange('');
          }} />
        )}
        {shouldShowError && firstError && (
          <Icon type="warn" title={firstError} />
        )}
      </div>
    </div>
  );
};

// Icon component
const Icon = ({ type, onClick, title }) => {
  return (
    <i 
      className={`weui_icon_${type}`} 
      onClick={onClick}
      title={title}
    />
  );
};

export default Input;