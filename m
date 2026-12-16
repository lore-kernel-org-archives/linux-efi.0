Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391695;
	b=FehHM6bcq5/wyNrejFd80S6oAkR45MKHqs7U6qMycOQdnwz9UtWy/yv6bDR6juy4jRZ3
	 j8+w8q2ymjybIcEvImHZAfdrOT21Ht+UVAJaAMb3RlPrinnQsJXwnnWLC6sx1OgTLekQ+
	 Fg39wU4A9Ym2zZjpVFlDNcJtXyY8fMgyyhQ6b7gKpEHLPg3vO/6k89KMY7WZ84AzBWriY
	 lvj/D/lM8KU9FzuwjRsbCVIOE9QOVxuIh8TwFpLch7mMMo/QoDvLBeggva1wRJ0JZsk+7
	 KwAVqpRbOqT1lJ6hZoNGIPU+TwX4nychoJSnAeqhzNOFBE6YCw6ANtQqtvtv8jbSKNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391695;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wlsOiawVMr+0iCiRrKR6nC3Za15iTXhzf9EV0LYcP/I=;
	b=yEhL5qL1Hz93AX9iKv0giEUDGJDh21VzYQCTcnovHJNygsJKQqTghal0rjvGdVXvg2Hp
	 0vdm3Amxi12NisKqjE7vLCXKp51Cbp63C9UM6NKxG9o26gTp7jCttj0uOXEioGdSn3Sqf
	 2fSmEVx2GK2AS30v56ZE783cBWaEgI+OsPzDu74rDsx99iaJuICjk3CpAfbEUph9I1qRq
	 j8+/Q4e2nVZZhHZAu4QqSMinTGeb9Gei/r0Cmo9/azSl7ueCUHTSDW8/Iot5RKYDc5I2R
	 +pmAAS54AyL9CfhqlLqEAAiuhVZyzlkL+Xe8JjSS9V/aDxEGRwmlOMtqcYJ1shMSTjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PQOztQ7K;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220F0606A329;
	Wed, 16 Dec 2026 03:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220F0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PQOztQ7K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797391694; x=1828927694;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wlsOiawVMr+0iCiRrKR6nC3Za15iTXhzf9EV0LYcP/I=;
  b=PQOztQ7KEimb+44X5WJfNJrNMcbcETGvRcIgUtvqdbSl0hlE7Mg6LXxl
   DwNqvHqgoXClz4CegYcF06JuYPus2mf46faVapBt3QugwAf8/UA8/h+YN
   c/h6ps07HjjAfPTEUScGraP6oP1wYGpuGqy/vBOxWxNqo3lIZ/WGvlDwk
   NDakCjlwazpeUj+QtZ/PvxlEC3hBS0JRbNFpLCJQUCfaYUepZfWlL19vG
   2EN9dbAqtujxHyoDKxru0oXOKgo0irc7+OlW5AQ0Qd95xiWIGsiEjXeT9
   Ngd9p0zT/lwPA24NU2nv44p5+TV67b1LcP5l20gvz2ikGPAxfpOTIbhXN
   Q==;
X-CSE-ConnectionGUID: Fg/zKs9nSc+rT4Il3JEv3Q==
X-CSE-MsgGUID: 1ojCO0zqT4qbfsFVoBLAKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6490667"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6490667"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:28:13 -0800
X-CSE-ConnectionGUID: gzVOUAstTdmrf9GX+6ubXw==
X-CSE-MsgGUID: eSoMlm1JRvCTPYEV8UEzqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17309460"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 15 Dec 2026 19:28:11 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdfgW-00000000KIZ-1vJh;
	Wed, 16 Dec 2026 03:28:08 +0000
Date: Wed, 16 Dec 2026 11:27:52 +0800
From: kernel test robot <lkp@intel.com>
To: Harshal Dev <harshal.dev@oss.qualcomm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Matt Fleming <matt@codeblueprint.co.uk>,
	Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-efi@vger.kernel.org, stable@vger.kernel.org,
	linux-kernel@vger.kernel.org, Dmitry Baryshkov <lumag@kernel.org>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: Re: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
Message-ID: <20261216111559.OZyPW4xl-lkp@intel.com>
References: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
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
In-Reply-To: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>

Hi Harshal,

kernel test robot noticed the following build errors:

[auto build test ERROR on b9e6e52465c9671bf006314041a9f8fd5277f9b1]

url:    https://github.com/intel-lab-lkp/linux/commits/Harshal-Dev/efi-efivars-Use-uninterruptible-down-in-efivars_unregister/20261215-153405
base:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
patch link:    https://lore.kernel.org/r/20261215-efi-null-and-lock-fix-v1-1-f53be10a348d%40oss.qualcomm.com
patch subject: [PATCH] efi: efivars: Use uninterruptible down() in efivars_unregister()
config: loongarch-allnoconfig (https://download.01.org/0day-ci/archive/20261216/20261216111559.OZyPW4xl-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216111559.OZyPW4xl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216111559.OZyPW4xl-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/firmware/efi/vars.c:108:2: error: statement requires expression of scalar type ('void' invalid)
     108 |         if (down(&efivars_lock))
         |         ^   ~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +108 drivers/firmware/efi/vars.c

    96	
    97	/**
    98	 * efivars_unregister - unregister an efivars
    99	 * @efivars: efivars to unregister
   100	 *
   101	 * The caller must have already removed every entry from the list,
   102	 * failure to do so is an error.
   103	 */
   104	int efivars_unregister(struct efivars *efivars)
   105	{
   106		int rv;
   107	
 > 108		if (down(&efivars_lock))
   109			return -EINTR;
   110	
   111		if (!__efivars) {
   112			pr_err("efivars not registered\n");
   113			rv = -EINVAL;
   114			goto out;
   115		}
   116	
   117		if (__efivars != efivars) {
   118			rv = -EINVAL;
   119			goto out;
   120		}
   121	
   122		pr_info("Unregistered efivars operations\n");
   123		__efivars = NULL;
   124	
   125		rv = 0;
   126	out:
   127		up(&efivars_lock);
   128		return rv;
   129	}
   130	EXPORT_SYMBOL_GPL(efivars_unregister);
   131	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
