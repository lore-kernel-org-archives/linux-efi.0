Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060907;
	b=nIPpcYjIFkO1LCE8DBy0ML9nzD856Gg+Qpyab1BB40fBcpOdAuaMIPOlPSIp26MQsn8c
	 9Z8TILSgXrl/Qlhl9dCJTNk918S0QW3kZuWJSXbwmFP+0bCylLjKSnv4FMeUqMC7ok0bQ
	 UIMvztkKnMU8WwjdSBmU5TKpqA7obWuTYBNV5ioMi4tkH0d0hwgNwUP/ZyM9YbfEuKo5m
	 zCSdrhfV8dWHU4TG0tRvmI0THbOFlc7N0BauDdATRRz6IkomI9y5GAlKD2YUm5H5lWya2
	 ioHFHSBN55/PRSHHgBT3YYUBUishxlnuw4MXXlHXmHjN4zRDW8elCThG5Dh9Uuic6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060907;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Organization:MIME-Version:
	 Content-Type;
	bh=krC135f6SiXqzX15NuI/A+FtjQc5ynCeDjs71b9lYio=;
	b=ce07pcWdOLoy0OI9HIT+/28951OriAt2nyinSQFRt/6RIH6jpQ2kRSgLz2rwttXZNj5X
	 7FuDh/KTYrxLUXn4FZGHuMdWAn05rPukNPEhCiRPV0n5aWLpxqLB7bbec/w/KgneczIKM
	 FcAWHQcmmN8xsMgrydUjwI2NdwpPJnlBXn7RndwV5tvY0xTad9QD6eX5sMz8T+fPT6GVh
	 P4ydeCo+VkDEsXnFX4EAofHvVC31ZzyAAj+PrK+eV1uGUigg33+/XrnEnCfPFt+jwOPbm
	 AS4sXQw5gfZ2snzN2TZ9BIG9yGxEIFQGbGB31SROw7mwMgqHGtSWgq+8rrWGP9Qc2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="N/gI5SgB";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDC1606A31C
	for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 17:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDC1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N/gI5SgB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796060907; x=1827596907;
  h=from:to:cc:subject:in-reply-to:references:date:
   message-id:mime-version;
  bh=krC135f6SiXqzX15NuI/A+FtjQc5ynCeDjs71b9lYio=;
  b=N/gI5SgBxFNP1kwdeASqql92IQgJ3jzgvS2k5/rJVukKLx1xJK7TRGH9
   8BubiCcNURccQzT7/WjqOh3iwnwGpUZuqbnB6a8wo/3NHNN8oDYnhLzcp
   NyI72mzp0pcb214y/QdFwtsDUgdzoh+8HeiuepXUVKK347lybhyEYwMHS
   lxGjxtpvJRfxu9Go3WChjLuSZVqi14jO03cZ9CVPJdosF73wJN+yWrBfa
   CM/fbIT2rp1P1ZowuuJoHNjiJhpNGLYko7S3KU8me0J/BFJ4RJVGGqVa8
   1oQBLrrkK10WG0l56Vm5mPhsPki7dzFFWIXTl/jO+oASAc9KZFR6ETQe1
   Q==;
X-CSE-ConnectionGUID: KmW2xbFMTki4yZ0gidaTYw==
X-CSE-MsgGUID: YEOuuuNgS0m2UPBH+rinew==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4810988"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4810988"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:48:25 -0800
X-CSE-ConnectionGUID: IKN0HB3MQsSpfscFPS8hRw==
X-CSE-MsgGUID: uy0SLWHFSVG1ZHrSc5Zb1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="15001092"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO jcompost-mobl.amr.corp.intel.com) ([10.125.110.223])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:48:24 -0800
From: Jeremy Compostella <jeremy.compostella@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>, ardb@kernel.org,
Cc: ilias.apalodimas@linaro.org,  linux-efi@vger.kernel.org,
  matthew.k.gumbel@intel.com,  kernel-dev@igalia.com,  kernel@gpiccoli.net,
  kexec mailing list <kexec@lists.infradead.org>
Subject: Re: [PATCH] efi: efibc: Optionally report panic as a reboot reason
In-Reply-To: <e27e23c5-bccc-70c1-e085-801ba75be394@igalia.com> (Guilherme
	G. Piccoli's message of "Mon, 30 Nov 2026 11:18:10 -0300")
References: <20261108003549.745697-1-gpiccoli@igalia.com>
	<87pkw9g4ol.fsf@jcompost-mobl.amr.corp.intel.com>
	<e27e23c5-bccc-70c1-e085-801ba75be394@igalia.com>
Date: Mon, 30 Nov 2026 10:48:23 -0700
Message-ID: <87h5gyrz14.fsf@jcompost-mobl.amr.corp.intel.com>
Organization: Intel Corporation - 2200 Mission College Blvd. Santa Clara,
	CA 95052. USA
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="

--=-=-=
Content-Type: text/plain
Content-Disposition: inline

"Guilherme G. Piccoli" <gpiccoli@igalia.com> writes:

> On 12/11/2026 17:44, Jeremy Compostella wrote:
>> It looks good to me.
>> 
>> "Guilherme G. Piccoli" <gpiccoli@igalia.com> writes:
>
> Thanks Jeremy! Do you agree if we add an Acked-by from you? Or maybe
> other tag if you prefer?
Acked-by works for me.

> Ard, WDYT about this one? Very minimal compared to the previous approach heh
> Is it OK from your perspective?
>
> Thanks,
>
>
> Guilherme

-- 
Jeremy
One Emacs to rule them all

--=-=-=--
