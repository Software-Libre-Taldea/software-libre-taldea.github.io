EKITALDIAK=build/ekitaldiak/laugarren-ekitaldia.html \
		   build/ekitaldiak/lehenengo-ekitaldia.html \
		   build/ekitaldiak/hirugarren-ekitaldia.html \
			 build/ekitaldiak/bigarren-ekitaldia.html
HTML=build/index.html \
     build/faq.html \
     build/fanzine.html \
     build/kontuak.html \
     build/ekitaldiak/index.html \
     $(EKITALDIAK)

all: $(HTML)

build/index.html: pages/home.html
	cp pages/home.html build/index.html
	python3 tools/apply_template.py --type empty $@

build/faq.html: pages/faq.html
	cp pages/faq.html build/faq.html
	python3 tools/apply_template.py --type empty $@

build/fanzine.html: pages/fanzine.html
	cp pages/fanzine.html build/fanzine.html
	python3 tools/apply_template.py --type empty $@

build/kontuak.html: pages/kontuak.html
	cp pages/kontuak.html build/kontuak.html
	python3 tools/apply_template.py --type empty $@

build/ekitaldiak/index.html: $(EKITALDIAK)
	python3 tools/generate_post_index.py --folder ekitaldiak > build/ekitaldiak/index.html

build/ekitaldiak/%.html: ekitaldiak/%.md
	python3 tools/remove_md_tags.py $< | cmark --unsafe --to html > $@
	python3 tools/apply_template.py --type post $@


clean:
	rm -rf $(HTML_PAGES)
