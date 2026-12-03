Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305701;
	b=dfM0bsQalXtGNJ9o1t59ES/e7oYvCYVhrZe0KRpyZZil/272btZjn3wby+5pJsgzSaF4
	 Bz4vplQihJmHNLzNCGRUEW+V8TW2ko9xTBphKEiWX8VLVrsW4Y5DIIMKFFzxyTNIx+dO/
	 naVXoVXYWNk3bu1LDHYSXarB48J5Dp9ZBihgulWlD6Firz885J1RIy1TJcXzZcoRdPCa8
	 SljqS48jc80ixoyfmq07jCd1GlyV9QZRvu8ipDJbS9/LKxnlxAYdF6XCZe6DKrTiI/IWb
	 m1jNbULOL7xRb5lsSDRlsqix0UzZYwxs6UTjiOJvEjLdDKYfzGnOXGdGQNtVADVIckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GpaL7+12ugERvoWGwa5ARTdEkShbjSXxp5Kprjc0SsU=;
	b=UnahTmydMLa1Xgb+cKfOKTXaN2jvXRwq12eJShsHMfECwb2FtTL8MujQoyccpT5/wWp7
	 4eRyWXYFg0gYCKV2nyFwW0DuCakNRnoO7/W/gsMN9OXo8i/vhX10b4NeuAV08/sjVZQJ8
	 Kc6FXywpjhQSyi8C2RN8+alz1xudqNQrrJ40OiEl9IKIw469m20RqQD4LgB9MA7n88DLi
	 l2HpIfiEUMxyJrgV/nnev/YRpvcSt4tqxHb53724uLAA8wSnMzyOPGBlgpRdQZj9aEs0n
	 RagVO9tAXZDIMWlq2Id9qRM3jFirzM59a1AA8nQIFkOzotZZA8N1IHQkY6DlgSjIvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUM3lPZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660AC606A322;
	Thu,  3 Dec 2026 13:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUM3lPZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35471F00896;
	Thu,  3 Dec 2026 13:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305701;
	bh=GpaL7+12ugERvoWGwa5ARTdEkShbjSXxp5Kprjc0SsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nUM3lPZOhcw8Pv3/388Ojn20wbzOH6GOi5ZMBKbs7/lkxfx4LEpBQyM3dTUfPFb6K
	 dwPLFIDH/Cx6sp7qgFH6HNdTj1ZDKkmHu2LKLMpr69XpfzOZ/iuunvnMOdzRSBPngC
	 Qbjh6623FvLh2avrL03qG8GQH8yYCAAholY7VyAb7CasGQAUFxesJSVlw8cwzLVoKb
	 EQRp60hLCcJ9XksFhWjPUMVb5ep4dDrmsgStUvhrTOo0/0QjcthYKMMCsrSPSXDR3N
	 KuOtQE8ObotWP0ZcdChlBV1Mbq4N9fl4cBIag3F/nSWHN5lC2781XqLZSKs/OW6ZoP
	 A647L4Hdl5WpA==
From: Sasha Levin <sashal@kernel.org>
To: Greg KH <gregkh@linuxfoundation.org>,
	linux-efi@vger.kernel.org,
	stable@vger.kernel.org,
	x86@kernel.org,
	regressions@lists.linux.dev,
	rafael@kernel.org,
	linux-acpi@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	V SS KARTHIK <vsskartheek@gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel() / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
Date: Thu,  3 Dec 2026 08:47:49 -0500
Message-ID: <2026-12-03-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
References: <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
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

> The full dmesg report is attached below.

The 8 seconds are here:

> [    0.347130] acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotplug+ PME+ AER- DPC+ LTR+
> [    8.352457] pci 0000:00:00.0: [8086:7d01] type 00 class 0x060000 conventional PCI endpoint

That is acpi_dev_power_up_children_with_adr() calling
acpi_bus_init_power(), the path that 2f4ddf2bd1ba ("ACPI: scan: Stop
calling acpi_bus_init_power() early") changed and that b91ad39f29ce
("ACPI: PM: Avoid initializing power management for absent devices")
fixes. This dmesg is from a plain 7.3.6, without that fix.

That fix isn't in 7.3.7; it is queued for the next 7.3.y release.
Could you test 7.3.6 or 7.3.7 with it applied (or the next 7.3.y -rc)
and report back?

-- 
Thanks,
Sasha
