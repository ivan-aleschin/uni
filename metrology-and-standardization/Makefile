# Комплект ПИН-41, вариант 1. Исходные задания остаются в папках работ.
.PHONY: submission
submission:
	python3 dz-1/main.py
	$(MAKE) -C dz-1 report.pdf
	$(MAKE) -B -C dz-2 report.pdf
	$(MAKE) -C dz-3 check
	$(MAKE) -C final-test report.pdf
	mkdir -p build
	cp dz-1/report.pdf build/БДЗ-1_Алешин_ПИН-41_В1.pdf
	cp dz-2/report.pdf build/БДЗ-2_Алешин_ПИН-41_В1-А.pdf
	cp dz-3/report.pdf build/БДЗ-3_Алешин_ПИН-41_В1.pdf
	cp final-test/report.pdf build/Итоговый-тест_Алешин_ПИН-41_В1.pdf
