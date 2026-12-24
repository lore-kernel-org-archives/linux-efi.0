Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115137;
	b=CMDtSoYn3mn+h9wDue7PkDa+KcZa59OnxUgHPx0o7KAaHOcpOJxRwtJ1cjyYEAOvD5nu
	 3WM0BfHtg6EP/0ZDR1pab/t4jayeNaaYGidgi6Uuwhg/GUqvmGm6pob5lOTXNmCzHXbXf
	 1JIckJdhMuNXc4de4WgDUTb4PcyCzp1h0T4plZFJHhULg9xfzRNDxiETYmgimQy0flIcO
	 FyhZfilS9URW4fiqZrEg+czxa6+jYLl8u7jYUHwRxZSfZaOOr4BaDrF084Vj3EhyRZqW1
	 MPftIo7vzaO1NnZIyi6bv8HJdBJ3dvOeY5z8sWGXrDmR0Rj/GMCIqE4npJN80B/EZQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VFEho/OKtIASYsxXEqUGFujaGkiYN9DmYSK5utPLeMw=;
	b=gCu55biXe/jzQXw9bp/DdI6t4+wEIaUn7b2gZA7ZdOqvGxt083L8XK154WUARU1rZ+T9
	 TixsrUoPX1wC3rZggbfUvCifxbrh0k7Ec0ATNqdzdQmOUG7MKkGTUFLMPaJfrgtwRFsUQ
	 g8XoJPRg4d8aYEDAi95TNAKcX5MNbLo6YZRFpAf6/FaE+3GslQzEs3VXV7enXZlObiLGi
	 4yOHih0Olm2JuABpiUpwDjxNobx0AUSD4urTjA2PpKTK7F0+ckzba/iXkE1Myx10oydM+
	 BFDRHUfZmI21cUWlTsY5nGnLkdvUs6pT0Nr/3NdnfA7QPhckYKrsVYHGi55KmcnkJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuRpVWmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9FCBC606A31A;
	Thu, 24 Dec 2026 12:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuRpVWmH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A55881F000D9;
	Thu, 24 Dec 2026 12:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115137;
	bh=VFEho/OKtIASYsxXEqUGFujaGkiYN9DmYSK5utPLeMw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iuRpVWmHVcplRyM1u69Dlkxcw8G1moYXfcmq/N6lbTo6sd59X1KUeCDosCJRGk34g
	 fd+nm/DFMQg3db1FfckUwC4Ah9703sUkj+guyRCpb+VAdwBqN9ckp173CfEMeI+OFe
	 7De3Yi9jKQtzM97a2O+POsU0HmurAyRByyNxFWgIAFaQf9Q+YB4t8sGBN2nPmXlwqt
	 kzT8zhOJb8YjnFxjJQ1qEZSTalfKRh9SDW2PFJ7CRifmuhZHUvIsRI/1zQZgBiwdnj
	 2XDkvoWldlPrEEQVj80zandhjx609vb0nnEAtm8RdiEGOa4dhlT8KJfuwcoE0aDMy+
	 Fr+PyT8bJ1S8A==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org
Subject: [PATCH RFC v4 08/10] efi/libstub: Install the LINUX_EFI_VTPM_GUID configuration table
Date: Thu, 24 Dec 2026 14:24:58 +0200
Message-ID: <20261224122500.2024904-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122500.2024904-1-jarkko@kernel.org>
References: <20261224122500.2024904-1-jarkko@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With CONFIG_TCG_VTPM_PROXY=y, vtpm_module_init() runs as a device
initcall, before the late initcall that invokes init_ima(). Both run
before prepare_namespace() mounts the root device.

Add vtpm_proxy_elf= to specify the absolute path to a TPM 2.0 emulator
on the kernel's EFI volume. The emulator is a statically linked 64-bit
ELF executable for x86-64. Read the file into table->data without
parsing ELF headers. Reject vtpm_proxy_elf= unless Secure Boot is
disabled.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 .../firmware/efi/libstub/efi-stub-helper.c    | 16 ++++
 drivers/firmware/efi/libstub/efistub.h        |  8 ++
 drivers/firmware/efi/libstub/file.c           | 78 ++++++++++++++++++-
 drivers/firmware/efi/libstub/x86-stub.c       | 15 ++++
 include/linux/efi.h                           |  9 +++
 5 files changed, 123 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/efi/libstub/efi-stub-helper.c b/drivers/firmware/efi/libstub/efi-stub-helper.c
index e50deec99686..31dc21d7ba10 100644
--- a/drivers/firmware/efi/libstub/efi-stub-helper.c
+++ b/drivers/firmware/efi/libstub/efi-stub-helper.c
@@ -23,6 +23,9 @@ bool efi_nokaslr = !IS_ENABLED(CONFIG_RANDOMIZE_BASE);
 bool efi_novamap;
 
 static bool efi_noinitrd;
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+char efi_vtpm_proxy_path[EFI_MAX_FILENAME_SIZE];
+#endif
 static bool efi_nosoftreserve;
 static bool efi_disable_pci_dma = IS_ENABLED(CONFIG_EFI_DISABLE_PCI_DMA);
 
@@ -72,6 +75,19 @@ efi_status_t efi_parse_options(char const *cmdline)
 		if (!val && !strcmp(param, "--"))
 			break;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+		if (!strcmp(param, "vtpm_proxy_elf")) {
+			if (*efi_vtpm_proxy_path || !val ||
+			    (*val != '/' && *val != '\\'))
+				return EFI_INVALID_PARAMETER;
+			len = strnlen(val, sizeof(efi_vtpm_proxy_path));
+			if (len == sizeof(efi_vtpm_proxy_path))
+				return EFI_INVALID_PARAMETER;
+			memcpy(efi_vtpm_proxy_path, val, len + 1);
+			continue;
+		}
+#endif
+
 		if (!strcmp(param, "nokaslr")) {
 			efi_nokaslr = true;
 		} else if (!strcmp(param, "quiet")) {
diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index b1b3d2b738cd..e7d9da716e7b 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -715,6 +715,9 @@ union efi_simple_file_system_protocol {
 #define EFI_FILE_MODE_WRITE	0x0000000000000002
 #define EFI_FILE_MODE_CREATE	0x8000000000000000
 
+#define EFI_FILE_DIRECTORY	0x0000000000000010
+#define EFI_MAX_FILENAME_SIZE	256
+
 typedef enum {
 	EfiPciIoWidthUint8,
 	EfiPciIoWidthUint16,
@@ -1109,6 +1112,11 @@ efi_status_t efi_low_alloc_above(unsigned long size, unsigned long align,
 
 efi_status_t efi_parse_options(char const *cmdline);
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+extern char efi_vtpm_proxy_path[EFI_MAX_FILENAME_SIZE];
+efi_status_t efi_vtpm_proxy_load(efi_loaded_image_t *image);
+#endif
+
 void efi_parse_option_graphics(char *option);
 
 efi_status_t efi_setup_graphics(struct screen_info *si, struct edid_info *edid);
diff --git a/drivers/firmware/efi/libstub/file.c b/drivers/firmware/efi/libstub/file.c
index b2601e284695..024fe8693ac7 100644
--- a/drivers/firmware/efi/libstub/file.c
+++ b/drivers/firmware/efi/libstub/file.c
@@ -12,8 +12,6 @@
 
 #include "efistub.h"
 
-#define MAX_FILENAME_SIZE	256
-
 /*
  * Some firmware implementations have problems reading files in one go.
  * A read chunk size of 1MB seems to work for most platforms.
@@ -33,7 +31,7 @@ static efi_guid_t fs_proto = EFI_FILE_SYSTEM_GUID;
 
 struct finfo {
 	efi_file_info_t info;
-	efi_char16_t	filename[MAX_FILENAME_SIZE];
+	efi_char16_t	filename[EFI_MAX_FILENAME_SIZE];
 };
 
 static efi_status_t efi_open_file(efi_file_protocol_t *volume,
@@ -93,6 +91,80 @@ static efi_status_t efi_open_volume(efi_loaded_image_t *image,
 	return status;
 }
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+efi_status_t efi_vtpm_proxy_load(efi_loaded_image_t *image)
+{
+	static efi_guid_t guid = LINUX_EFI_VTPM_GUID;
+	unsigned long max_chunk = efi_nochunk ? ULONG_MAX : EFI_READ_CHUNK_SIZE;
+	unsigned long size, addr, alloc_size;
+	efi_file_protocol_t *volume, *file;
+	struct linux_efi_vtpm *table;
+	struct finfo fi;
+	efi_status_t status;
+	u8 secure_boot;
+	u8 *data;
+
+	/* efi_get_secureboot() also honors shim's insecure mode. */
+	size = sizeof(secure_boot);
+	status = get_efi_var(L"SecureBoot", &EFI_GLOBAL_VARIABLE_GUID, NULL,
+			     &size, &secure_boot);
+	if (status != EFI_SUCCESS || size != sizeof(secure_boot) || secure_boot)
+		return EFI_SECURITY_VIOLATION;
+
+	for (size_t i = 0; i < ARRAY_SIZE(fi.filename); i++) {
+		if (!isascii(efi_vtpm_proxy_path[i]))
+			return EFI_INVALID_PARAMETER;
+		fi.filename[i] = efi_vtpm_proxy_path[i];
+		if (!fi.filename[i])
+			break;
+	}
+
+	status = efi_open_volume(image, &volume);
+	if (status != EFI_SUCCESS)
+		return status;
+	status = efi_open_file(volume, &fi, &file, &size);
+	efi_call_proto(volume, close);
+	if (status != EFI_SUCCESS)
+		return status;
+	if (fi.info.attribute & EFI_FILE_DIRECTORY) {
+		status = EFI_INVALID_PARAMETER;
+		goto close;
+	}
+	if (!size || size > EFI_VTPM_MAX_SIZE) {
+		status = EFI_BAD_BUFFER_SIZE;
+		goto close;
+	}
+
+	alloc_size = struct_size(table, data, size);
+	status = efi_allocate_pages(alloc_size, &addr, ULONG_MAX);
+	if (status != EFI_SUCCESS)
+		goto close;
+	table = (void *)addr;
+	table->size = size;
+	data = table->data;
+	while (size) {
+		unsigned long chunk = min(size, max_chunk);
+
+		status = efi_call_proto(file, read, &chunk, data);
+		if (status != EFI_SUCCESS)
+			goto free;
+		if (!chunk || chunk > size || chunk > max_chunk) {
+			status = EFI_LOAD_ERROR;
+			goto free;
+		}
+		data += chunk;
+		size -= chunk;
+	}
+	status = efi_bs_call(install_configuration_table, &guid, table);
+free:
+	if (status != EFI_SUCCESS)
+		efi_free(alloc_size, addr);
+close:
+	efi_call_proto(file, close);
+	return status;
+}
+#endif
+
 static int find_file_option(const efi_char16_t *cmdline, int cmdline_len,
 			    const efi_char16_t *prefix, int prefix_size,
 			    efi_char16_t *result, int result_len)
diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
index c5371bae32c7..c06088c545ab 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -1013,6 +1013,21 @@ void __noreturn efi_stub_entry(efi_handle_t handle,
 	if (boot_params->secure_boot == efi_secureboot_mode_unset)
 		boot_params->secure_boot = efi_get_secureboot();
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (*efi_vtpm_proxy_path) {
+		if (!image)
+			status = EFI_UNSUPPORTED;
+		else if (boot_params->secure_boot != efi_secureboot_mode_disabled)
+			status = EFI_SECURITY_VIOLATION;
+		else
+			status = efi_vtpm_proxy_load(image);
+		if (status != EFI_SUCCESS) {
+			efi_err("Failed to load vTPM emulator: 0x%lx\n", status);
+			goto fail;
+		}
+	}
+#endif
+
 	/* Ask the firmware to clear memory on unclean shutdown */
 	efi_enable_reset_attack_mitigation();
 
diff --git a/include/linux/efi.h b/include/linux/efi.h
index a1e5e8177b03..bae1e76ad287 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -416,6 +416,7 @@ void efi_native_runtime_setup(void);
 #define LINUX_EFI_LOADER_ENTRY_GUID		EFI_GUID(0x4a67b082, 0x0a4c, 0x41cf,  0xb6, 0xc7, 0x44, 0x0b, 0x29, 0xbb, 0x8c, 0x4f)
 #define LINUX_EFI_RANDOM_SEED_TABLE_GUID	EFI_GUID(0x1ce1e5bc, 0x7ceb, 0x42f2,  0x81, 0xe5, 0x8a, 0xad, 0xf1, 0x80, 0xf5, 0x7b)
 #define LINUX_EFI_TPM_EVENT_LOG_GUID		EFI_GUID(0xb7799cb0, 0xeca2, 0x4943,  0x96, 0x67, 0x1f, 0xae, 0x07, 0xb7, 0x47, 0xfa)
+#define LINUX_EFI_VTPM_GUID			EFI_GUID(0xd20dda00, 0xd988, 0x4495,  0x8d, 0xc1, 0x15, 0x9a, 0x9f, 0xd2, 0x19, 0x13)
 #define LINUX_EFI_MEMRESERVE_TABLE_GUID		EFI_GUID(0x888eb0c6, 0x8ede, 0x4ff5,  0xa8, 0xf0, 0x9a, 0xee, 0x5c, 0xb9, 0x77, 0xc2)
 #define LINUX_EFI_INITRD_MEDIA_GUID		EFI_GUID(0x5568e427, 0x68fc, 0x4f3d,  0xac, 0x74, 0xca, 0x55, 0x52, 0x31, 0xcc, 0x68)
 #define LINUX_EFI_MOK_VARIABLE_TABLE_GUID	EFI_GUID(0xc451ed2b, 0x9694, 0x45d3,  0xba, 0xba, 0xed, 0x9f, 0x89, 0x88, 0xa3, 0x89)
@@ -1361,6 +1362,14 @@ struct linux_efi_initrd {
 	unsigned long	size;
 };
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+#define EFI_VTPM_MAX_SIZE	SZ_16M
+struct linux_efi_vtpm {
+	u64 size;
+	u8 data[] __counted_by(size);
+};
+#endif
+
 /* Header of a populated EFI secret area */
 #define EFI_SECRET_TABLE_HEADER_GUID	EFI_GUID(0x1e74f542, 0x71dd, 0x4d66,  0x96, 0x3e, 0xef, 0x42, 0x87, 0xff, 0x17, 0x3b)
 
-- 
2.47.3

