Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219375;
	b=FaREaQzhNsgvyA0pxvJk01IJt7p4GD6lIgoS6Md2/KUl+aEPfTVue+E1jXc9WjNwO6Fq
	 ag1vHipFBIFBO5BgYeZhg0EtdfgIwnupHbYHqTGGPCIS/whnLt+N3UOM0QKCcxxslC3fp
	 tAcs2twS7P5rlsDu7ze0bI0KgctQXYB8ejZk4xYOasI/xK6t+jSFm10Ig2lQlD2bEafCe
	 bW4lx8LVkHR9ey6wx04Bv1ndhV6Qk1+t5f0EoDJitzMRrwtYciL2NAl+1qpY6EHY4i/3U
	 0NVIGH037Jg7e7On6UfaTiiVNrRLV76YuIZYtUuixjiP8C4jac2RMDC859kXER9SAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bKSQ4ftPpF5StE9v/6NCoYzuuuLM8VHo3ZBgrozgwFE=;
	b=q44C0rPtSmVtjbl0+dHGUgY9877s57J5aeKyvGxnN05u+kYqwdJhnvxl+ZXc55eVpaFJ
	 GhMeb61h5N8A4tf2qEuXB7FRRwpJfnkLPhfSlJyaaIw1kfGUtovSl0d+omgfiJ84ifkJM
	 8hRQTzDfg3cNeTkBpaH/H7npCJ24O4erCmFaVvbBFoDV6iK3wkDFHI8LJKVaV3pEydCzi
	 D7Op0tKL2tngQkPKH2dIDsNVlwbAMYYjaGSNr4M1cwENtcv+t5Ka0dTRcAhiXnWtFLR5p
	 Trc6Hu7ZXnweTT92OU1WoWvIeGIn6EILE0Dooqr0EIbG4TDcXI83m2DecDVllcVEPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQBgGbGI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC38B60A2601;
	Wed,  2 Dec 2026 13:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQBgGbGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466091F00A28;
	Wed,  2 Dec 2026 13:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219375;
	bh=bKSQ4ftPpF5StE9v/6NCoYzuuuLM8VHo3ZBgrozgwFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQBgGbGISPnBhf1ERJlApzulB9YzvrBRN/aEPeFfHScttqVRX/xDzmWlbu8YdjRP/
	 7mZ0sebFsoZyElpxDn6mZf94hyrXD/pBpyTfhjVsyXeGyJ9kVGCHK5oKbfHsj7Exi2
	 fvq65DlYDMEGVj/7m8aeqvQjovjR8tSpsc+5nSttIffhnpgLPGCkc/Fz0HHkZ3VwGi
	 fWHHCBzDdO/qMdl1SKhlg1pWiF0rh72jEbYNXYq2IcQpFbUjtHDKe/YpKmzEVApzWh
	 q/2I0eptFfOrZBeSyDnVaf4ceWRi+PJoLWon8jR00T/ePnUcUO748yiGEmMzyFItuq
	 s6Nq7tSsIRzHA==
From: Sasha Levin <sashal@kernel.org>
To: Greg KH <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org,
	x86@kernel.org,
	linux-efi@vger.kernel.org,
	regressions@lists.linux.dev
Cc: Sasha Levin <sashal@kernel.org>,
	V SS KARTHIK <vsskartheek@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-acpi@vger.kernel.org
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel() / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
Date: Wed,  2 Dec 2026 08:48:41 -0500
Message-ID: <2026-12-01-1-daily-reply-0028@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
References: <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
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

> git bisect between v7.3.5 and v7.3.6 points to:
>
>   d201427d0319 ("ACPI: scan: Stop calling acpi_bus_init_power() early")
>   (upstream 2f4ddf2bd1ba)

b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
devices") is a fix for the commit you bisected to, and it is queued for
the next 7.3.y release. Could you test it on top of 7.3.6?

If the delay is still there with it, please send the full dmesg of a
boot with initcall_debug (the journal log doesn't show where the 8
seconds go), and try mainline as well.

Adding Rafael and linux-acpi.

-- 
Thanks,
Sasha
