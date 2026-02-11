ZIP = Dungeondraft-1.2.0.1-Linux64.zip

.PHONY: build clean

build: $(ZIP)
	flatpak-builder --user --install --force-clean build-dir com.dungeondraft.Dungeondraft.yml

clean:
	rm -rf build-dir .flatpak-builder
