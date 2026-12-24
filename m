Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115141;
	b=ps18et2q+PWHf3HPnr8BH9X+tqYbsLXrq64ELFPk0YdsmqZ6VMFFCigcLWeShTu+IwBT
	 pUjOuCCMhLkA7p1022mvJD/aaDIS9H4b49bkBT+peR+7rIC+LeF/M1GZkot55I8gflKgj
	 Iozry11O9Z/YwCh8i7KXKrGx7aDfhHosPfXYwp7et4B+BefuuMdUuclJYbgaLppfG3MRv
	 jgp978BEJOayjCUZ+RB/oZPgesj7pZ9NFxW2QFqUpMYrQe5SQIkXSFSa+GdtdCJT7lCde
	 cAqKLd87g8ofK/hFOtLeozaGazGFbBPqTO1pJpbfAfkfTWTWPhxBmm5vf40/eqBL7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+e8Q1l9bG/aA0/4WkbvjDJXOPmwF3B8YTSduPajbay0=;
	b=1cWOErddsJoeEhxfxpGOM+zKBlY+EFT3+yTBo31VJ5ZGfnpuzEnWZNRLFl4c/HOMhGCG
	 0x9f8ydF/W1iSyYuMw71B1z1/KQoE79w7HN4cSZUqSgEbNxvTG9DgAKUTof40XmLyglLr
	 4Ko3eivvRbgR4glb3NxilWPzJ4DHFfmlnMfFnGlkRauW2b9m0iAfSzARHq3bfGgTI7T7A
	 O6IQGy/kWmZHFGHNDOZ5EfKZvsNf/KKMEMkPV2wX8wt82uUtkQoOsE6OUXZInEcJbaFun
	 ywqbux2sSB4+VWwlNXUMDCSMlcPdtfldPe/GW9d9P02pjrzuQct3S4v1yK6Pmf2UfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFbH9uBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7ADC8606A32A;
	Thu, 24 Dec 2026 12:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFbH9uBJ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8D7F71F008B5;
	Thu, 24 Dec 2026 12:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115141;
	bh=+e8Q1l9bG/aA0/4WkbvjDJXOPmwF3B8YTSduPajbay0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jFbH9uBJQXgh/b4Y1YpN1VqxDw/Z8GOob8pnR6ioirVTZHCZpBNp/qvFNjtYgiw7t
	 lGfaJT6m7/slBG/m0RhyEMY9zg+snea0OMBJmvAb0nXXJKET+AUpYxR6C0omErLe1l
	 qGwAucMpkX8V9NtQEn7qrHekGAo+oUoC1WsQqn2V2KNGXQal1wJRmbJkW2XKBPx4b4
	 s05Xa/gI+7iqrKmBuTr6g7bfZN2bCvf27SteTELD2Rj/bjzl5DIApm5OG47CJSGMDg
	 gaFh8hkaizSRvqiKNNByUkyWYZRUsjJH3pvZ3a3r0l+opsbLYsTDfSWBJK1+OyhW/v
	 NyApxbIbkDYvg==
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
Subject: [PATCH RFC v4 09/10] x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
Date: Thu, 24 Dec 2026 14:24:59 +0200
Message-ID: <20261224122500.2024904-10-jarkko@kernel.org>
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

The kernel can reuse EFI_LOADER_DATA pages before vtpm_module_init()
runs. These pages hold the TPM 2.0 emulator, a statically linked 64-bit
ELF executable.

Call memblock_reserve_kern() in reserve_vtpm() to reserve the pages
containing struct linux_efi_vtpm and its data.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/x86/platform/efi/efi.c | 64 +++++++++++++++++++++++++++++++++++++
 include/linux/efi.h         |  7 ++++
 2 files changed, 71 insertions(+)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index fd4a5b35d249..f7d08b5d826c 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -58,7 +58,58 @@ static unsigned long efi_runtime, efi_nr_tables;
 
 unsigned long efi_fw_vendor, efi_config_table;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+static unsigned long vtpm_phys __initdata = EFI_INVALID_TABLE_ADDR;
+static bool vtpm_requested __initdata;
+struct efi_vtpm_image efi_vtpm __initdata;
+
+static int __init parse_vtpm(char *arg)
+{
+	vtpm_requested = arg && *arg;
+	return 0;
+}
+early_param("vtpm_proxy_elf", parse_vtpm);
+
+static int __init reserve_vtpm(void)
+{
+	struct linux_efi_vtpm *table;
+	efi_memory_desc_t md;
+	size_t size, len;
+	int rc;
+
+	if (boot_params.secure_boot != efi_secureboot_mode_disabled ||
+	    !PAGE_ALIGNED(vtpm_phys) || efi_mem_desc_lookup(vtpm_phys, &md) ||
+	    md.type != EFI_LOADER_DATA)
+		return -EINVAL;
+
+	table = early_memremap(vtpm_phys, sizeof(*table));
+	if (!table)
+		return -ENOMEM;
+	size = table->size;
+	early_memunmap(table, sizeof(*table));
+	if (!size || size > EFI_VTPM_MAX_SIZE)
+		return -EINVAL;
+
+	len = PAGE_ALIGN(struct_size_t(struct linux_efi_vtpm, data, size));
+	if (len > efi_mem_desc_end(&md) - vtpm_phys ||
+	    !e820__mapped_all(vtpm_phys, vtpm_phys + len, E820_TYPE_RAM) ||
+	    memblock_is_region_reserved(vtpm_phys, len))
+		return -EINVAL;
+
+	rc = memblock_reserve_kern(vtpm_phys, len);
+	if (rc)
+		return rc;
+
+	efi_vtpm.base = vtpm_phys;
+	efi_vtpm.size = size;
+	return 0;
+}
+#endif
+
 static const efi_config_table_type_t arch_tables[] __initconst = {
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	{LINUX_EFI_VTPM_GUID,		&vtpm_phys,		"vTPM"		},
+#endif
 #ifdef CONFIG_X86_UV
 	{UV_SYSTEM_TABLE_GUID,		&uv_systab_phys,	"UVsystab"	},
 #endif
@@ -448,6 +499,9 @@ static int __init efi_systab_init(unsigned long phys)
  *   data, which is released to the page allocator once the kernel is up and
  *   running, and so the table is stale by the time kexec boots the next kernel.
  *
+ * - The vTPM table holds the executable itself. The proxy driver frees
+ *   the pages after copying it to ramfs.
+ *
  * - The TPM event log table is installed by the EFI stub too. It is allocated
  *   from EFI loader data rather than ACPI reclaim memory, as the latter would
  *   create an E820 entry that may move around between boots, which breaks
@@ -469,6 +523,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
 
 	return efi_guidcmp(*guid, LINUX_EFI_INITRD_MEDIA_GUID) &&
 	       efi_guidcmp(*guid, LINUX_EFI_TPM_EVENT_LOG_GUID) &&
+	       efi_guidcmp(*guid, LINUX_EFI_VTPM_GUID) &&
 	       efi_guidcmp(*guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID);
 }
 
@@ -522,6 +577,15 @@ void __init efi_init(void)
 	if (efi_config_init(arch_tables))
 		return;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (vtpm_requested) {
+		int rc = reserve_vtpm();
+
+		if (rc)
+			pr_err("Cannot reserve vTPM emulator: %d\n", rc);
+	}
+#endif
+
 	/*
 	 * Note: We currently don't support runtime services on an EFI
 	 * that doesn't match the kernel 32/64-bit mode.
diff --git a/include/linux/efi.h b/include/linux/efi.h
index bae1e76ad287..5eeeebd3a44e 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1368,6 +1368,13 @@ struct linux_efi_vtpm {
 	u64 size;
 	u8 data[] __counted_by(size);
 };
+
+struct efi_vtpm_image {
+	phys_addr_t base;
+	size_t size;
+};
+
+extern struct efi_vtpm_image efi_vtpm;
 #endif
 
 /* Header of a populated EFI secret area */
-- 
2.47.3

