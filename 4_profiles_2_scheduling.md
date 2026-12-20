# Profile scheduling

`Read time: <2 minutes`

You can adjust the schedule by right-clicking a profile and selecting <kbd>Profile&nbsp;Settings</kbd>.

![0_profile_settings_location.jpg](images/4_profiles/0_profile_settings_location.jpg)

## Examples

### Work profile

Depending on your use case, you may want your TFC profiles to appear online only during e.g. business hours by 
* Disabling `Bring profile online upon login`
* Enabling all week-day settings
* Setting Monday through Friday to `09:00` to `17:00`
* Setting weekend to start and stop to same value, e.g. `00:00` to disable the day. You can alternatively leave the day `disabled`, and TFC will ignore the time you've set for that day.

![1_work_profile_and_business_hours.jpg](images/4_profiles/1_work_profile_and_business_hours.jpg)


### Night shift

Starting at `20:00` and stopping at `04:00` will keep the profile online past midnight and until stop at time of the of next day.

![2_night_shift_hours.jpg](images/4_profiles/2_night_shift_hours.jpg)

>[!Warning]
>TFC will **NOT** actively prevent you from bringing a profile online outside its scheduled hours. Be mindful when you bring profiles online.


## Timezones

Enabling scheduling always requires you to select a timezone for the profile. This ensures that your profile comes online at same hours even if you'd relocate to different time zone and your system clock updates. The example image above shows a profile that appears online during business hours in the Eastern Time Zone.
