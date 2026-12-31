variable "lessons" {
  description = "Lesson numbers to run. Null means all lessons"
  type        = set(number)
  default     = null
}

variable "shots" {
  description = "Shots per circuit (100 to 99999)."
  type        = number
  default     = 4000
}

variable "seed" {
  description = "Random seed."
  type        = number
  default     = 42
}

variable "lesson_inputs" {
  description = "Extra inputs per lesson"
  type        = map(map(string))
  default     = {}
}

variable "results_dir" {
  description = "Folder for result files. Null means ./results."
  type        = string
  default     = null
}
