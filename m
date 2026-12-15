Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309659;
	b=p55d6EFVcMmHDnJS+XBgzSjNsGBwmUWsS30GJqC7KVugAgeYEJKwVfST38o7J5gGL563
	 qGoJWbiht+k+KgylaG7Gsu0uhomnAtIA0oaUf4aATO97Fcpgt9JTN7Q3CFSCborw5oR00
	 peEziZUrsMYMPHVcdUEFZ12a9GLFzgxEQi/8m3CP5Arb+ZgN8ed6JMZyDsTAa9uFEpzTy
	 LOClegUMDlGzGyuVRw7kyGWo/N7Eq94Tzk2OpIyauPm4iY81p/IlwIS84SswP8dskA/K1
	 V1MMHMI0AOktjtg6qAB4NzAQJTj/+76MohcSShAEDi8TeUZYJckPGOILZ9SkuQ7pndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309659;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=luZP97OjilzG6eAv31owiys4W3R1iFNRXDy8jEI8FSs=;
	b=h0SiGh4JIFV2Dre1SebjUhZMemo745DilwazXUCN1PVyDia9jt/sz4vmNcw7Y1A1JcgI
	 PybYVctxyS/bD/HjQ3CT5gtKfLXjh8zmWByUeo5ARTHdT62/TA70VUHa4I1Zi1pymmHvk
	 b+wseUAyTp4WEkeUL4rQVNgEhjAKBTDP58w6FOBm83SG4WBMDV+sxEGEebu6Auq5JAjKP
	 8HxdeHIWr6e2UAIraBFVbF8NZwBmujFYbjgPKpi+nsTp2YzCTjTuvCt14cIBFp4pD44Yx
	 LQ8jj2klIRLhOpn76Q2CBxCEhB8kcuPQIEcI9TPVQfeBqzJSHEPXd6DlRfsn3eP4bgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JSdwjrxL;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CAE9606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 04:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=JSdwjrxL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=JSdwjrxLIBmqsEM9mAb520XTI0KYE9fzI6BbbxnYkEwplH9rM1lASJojPNP5N0ocqqXSYLKA56k4T
	 +ODOOg8RiFF7p3puOa8nbqtm3AtTKBDzsVpS+IQCbcWQvqZzECI2vnHfN3oOvFQ45yRc9MaMXjt64R
	 5dtAGw0JUeQmmB8k=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b20c4d61a8-cf218;
	Tue, 15 Dec 2026 12:40:54 +0800 (CST)
X-RM-TRANSID:2ee36b20c4d61a8-cf218
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[10.55.1.72])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b20c4d39f0-49ec9;
	Tue, 15 Dec 2026 12:40:54 +0800 (CST)
X-RM-TRANSID:2ee76b20c4d39f0-49ec9
From: tongzhiwei <tongzhiwei@cmss.chinamobile.com>
To: Mikulas Patocka <mpatocka@redhat.com>
Cc: tongzhiwei@cmss.chinamobile.com,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Zheng Gu <cengku@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-pcache: fix use-after-free of cache segments on teardown
Date: Tue, 15 Dec 2026 12:38:28 +0800
Message-ID: <20261215043831.1065-2-tongzhiwei@cmss.chinamobile.com>
X-Mailer: git-send-email 2.45.0.windows.1
In-Reply-To: <267d1742-767a-fa5c-f6db-d27b8547d486@redhat.com>
References: <20261127032934.484-1-tongzhiwei@cmss.chinamobile.com> <267d1742-767a-fa5c-f6db-d27b8547d486@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mikulas,

Thank you for the review and the cleanup.
I duplicated the static function to avoid widening
what cache.c exports, but I agree with your version.

One minor request (feel free to disregard it if it is too late):
could you drop the "NOTE: this fix is found by LLM but reviewed by
human." line from the commit message?  That kind of note belongs
below the '---' line rather than in the permanent message, and the
LLM-claim is already on record in the list archive.

tongzhiwei


