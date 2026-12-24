Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102861;
	b=4I5p8AJFhQmyEE5+4w9KOi8qntv/aY5HyXlRerQbHq+IXWa7PRNvCMm+ZiQcaC/8x2Gc
	 Dv4FPCT4JBzsxXy40LVSybLRKv0vrQVjHPmYyiHHYpCfYPBbHCg5Sg6k+HnTMIZYzVCTX
	 ZpKTr1ro8/99FcALzmGQ2cREBWXymG7FyY0po3QbkM0AGiFSCWdCs5l0njLjM2maXGWEm
	 tetOUWkUQ4o0hgqvzYCu0gE0B4ohmpcXtX0ZhA1hSSAg9uim7zGkbXKKq47wyEl5iXz5c
	 2Xx3gr2fV5aBr2o7j+PGs7VP0nM22YOKqS2r2/Uit3zl0kTdHotTUm3Oet7CCkBybvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dWGEltL3tk3bhp1v3fKRsWrr9swNwms1Hr8vy8E2cOI=;
	b=NqhgCoo72B17ZE82hfsZHSe2VllvUIAOMZXEhHJSwKCp/y4xn1I6eO0ibB0zaICumlzC
	 0ZO2WchnLMfpht8eEgybYahTnXFhohUubTvYg0i0AIrVv4kXTIV35mXXQ6ydyPrN4KUBN
	 UgmyGrtBOO+p6BYCvi8lV23kw3ubOdjBdj+Nuz1GqvvmjJoJKj/uSwrbuxzGSPEKow64x
	 yD5N20voMVFvKjz/iVCC0eZjbn0aa31YOD/BfPoVOnhTL/FHZr1swMRvfH8dchWGW3X2f
	 hq/XIChFt4nzUxnGNzqfb5AZM7uf9aKmTbpMoyBm34BbY1cDTm2GePo4VsgMRmRtOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aQ5lImJG;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CFC606A321;
	Thu, 24 Dec 2026 09:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CFC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aQ5lImJG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798102861; x=1829638861;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dWGEltL3tk3bhp1v3fKRsWrr9swNwms1Hr8vy8E2cOI=;
  b=aQ5lImJGDZYK/XsTuTDD9iku6kZGyWh/AwWb/s+8ZWrt7wSpHwyZ1y+C
   4NtYsElqvxg8t8cWU3lNbGM7EK/IN6EbPFCNtF6HXe8VBX3qr7F2IHTyC
   ll5/4EQeZKp7yyHMawXeX+KnYmWiB7tdZgcE5ugzof9HKsIx4o4ZI1mfp
   VU3FrLBcAQ7KwYWK/aQT2kdlklTpw/GLUFYhsrqz+ASIND/Rgh0st37EK
   UNbY/DhpjkUSb2lQ6ItWg5Qwm+oFmJdjpcOgigx3LOF3Rt9+bXZZVtq5m
   PuG9fbe2sJQU/p84RsRTGSApBLMJkxSwlGDxNrF7TxQsukTCbqPth/b/I
   w==;
X-CSE-ConnectionGUID: 1na8FXghR8umEx5RfUiVZw==
X-CSE-MsgGUID: dOucMyr6T/WPUOM25Xu/GQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="6824955"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="6824955"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:01:00 -0800
X-CSE-ConnectionGUID: pBFfHK2IT3mu/l4Oag6aQg==
X-CSE-MsgGUID: SWuio9cWQnKdLUDHOb/i1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19204088"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 24 Dec 2026 01:00:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgegx-000000001lj-1Q7D;
	Thu, 24 Dec 2026 09:00:55 +0000
Date: Thu, 24 Dec 2026 09:59:58 +0100
From: kernel test robot <lkp@intel.com>
To: Frieder Schrempf <frieder@fris.de>, Jean Delvare <jdelvare@suse.com>
Cc: oe-kbuild-all@lists.linux.dev, Adriana Nicolae <adriana@arista.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Rob Herring <robh@kernel.org>, linux-efi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Frieder Schrempf <frieder.schrempf@kontron.com>
Subject: Re: [PATCH v7] firmware: dmi: Add support for reading the SMBIOS3
 entry point from DT
Message-ID: <20261224095009.5RvjjkMN-lkp@intel.com>
References: <20261223-dmi-smbios-from-dt-v7-1-6195c162e1cc@kontron.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-dmi-smbios-from-dt-v7-1-6195c162e1cc@kontron.com>

Hi Frieder,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Frieder-Schrempf/firmware-dmi-Add-support-for-reading-the-SMBIOS3-entry-point-from-DT/20261223-141258
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261223-dmi-smbios-from-dt-v7-1-6195c162e1cc%40kontron.com
patch subject: [PATCH v7] firmware: dmi: Add support for reading the SMBIOS3 entry point from DT
config: i386-randconfig-2302-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224095009.5RvjjkMN-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224095009.5RvjjkMN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224095009.5RvjjkMN-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/firmware/dmi_scan.c:712:11: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void [noderef] __iomem *p @@     got void * @@
   drivers/firmware/dmi_scan.c:712:11: sparse:     expected void [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:712:11: sparse:     got void *
>> drivers/firmware/dmi_scan.c:717:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *addr @@     got void [noderef] __iomem *p @@
   drivers/firmware/dmi_scan.c:717:25: sparse:     expected void *addr
   drivers/firmware/dmi_scan.c:717:25: sparse:     got void [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:742:27: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected char [noderef] __iomem *p @@     got void * @@
   drivers/firmware/dmi_scan.c:742:27: sparse:     expected char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:742:27: sparse:     got void *
   drivers/firmware/dmi_scan.c:746:41: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *addr @@     got char [noderef] __iomem *p @@
   drivers/firmware/dmi_scan.c:746:41: sparse:     expected void *addr
   drivers/firmware/dmi_scan.c:746:41: sparse:     got char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:760:19: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected char [noderef] __iomem *p @@     got void * @@
   drivers/firmware/dmi_scan.c:760:19: sparse:     expected char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:760:19: sparse:     got void *
   drivers/firmware/dmi_scan.c:764:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *addr @@     got char [noderef] __iomem *p @@
   drivers/firmware/dmi_scan.c:764:33: sparse:     expected void *addr
   drivers/firmware/dmi_scan.c:764:33: sparse:     got char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:778:19: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected char [noderef] __iomem *p @@     got void * @@
   drivers/firmware/dmi_scan.c:778:19: sparse:     expected char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:778:19: sparse:     got void *
   drivers/firmware/dmi_scan.c:791:49: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *addr @@     got char [noderef] __iomem *p @@
   drivers/firmware/dmi_scan.c:791:49: sparse:     expected void *addr
   drivers/firmware/dmi_scan.c:791:49: sparse:     got char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:809:49: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *addr @@     got char [noderef] __iomem *p @@
   drivers/firmware/dmi_scan.c:809:49: sparse:     expected void *addr
   drivers/firmware/dmi_scan.c:809:49: sparse:     got char [noderef] __iomem *p
   drivers/firmware/dmi_scan.c:814:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void *addr @@     got char [noderef] __iomem *p @@
   drivers/firmware/dmi_scan.c:814:33: sparse:     expected void *addr
   drivers/firmware/dmi_scan.c:814:33: sparse:     got char [noderef] __iomem *p

vim +712 drivers/firmware/dmi_scan.c

   679	
   680	/**
   681	 * dmi_scan_from_dt - Find the SMBIOS3 entry point via the device tree
   682	 *
   683	 * Non-EFI bootloaders can pass the physical address of the SMBIOS3 entry
   684	 * point structure in the "smbios3-entrypoint" property of the /chosen node.
   685	 * The property is encoded as one or two cells.
   686	 *
   687	 * Return: true if a valid SMBIOS3 entry point was found, false otherwise.
   688	 */
   689	static bool __init dmi_scan_from_dt(void)
   690	{
   691		char buf[SMBIOS3_ENTRY_POINT_SIZE];
   692		const void *prop;
   693		void __iomem *p;
   694		u64 addr;
   695		int len;
   696	
   697		if (!IS_ENABLED(CONFIG_OF) || !of_chosen)
   698			return false;
   699	
   700		prop = of_get_property(of_chosen, "smbios3-entrypoint", &len);
   701		if (!prop || (len != sizeof(u32) && len != sizeof(u64)))
   702			return false;
   703	
   704		if (len == sizeof(u64))
   705			addr = get_unaligned_be64(prop);
   706		else
   707			addr = get_unaligned_be32(prop);
   708	
   709		if (addr > PHYS_ADDR_MAX - SMBIOS3_ENTRY_POINT_SIZE)
   710			return false;
   711	
 > 712		p = dmi_early_remap(addr, SMBIOS3_ENTRY_POINT_SIZE);
   713		if (!p)
   714			return false;
   715	
   716		memcpy_fromio(buf, p, sizeof(buf));
 > 717		dmi_early_unmap(p, SMBIOS3_ENTRY_POINT_SIZE);
   718	
   719		return !dmi_smbios3_present(buf);
   720	}
   721	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
