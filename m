Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288565;
	b=D5fjxWXf802rWmkVTQXZlkL3R3iCakUaqLQsnBNyRQBNAP6u1GExmDKJ6Rg8VlBV4cSh
	 jbbDjzaEk/EQq/xAQBMAWzNUIsBhCE6BIKA3yLDwpNxxp2dTzTUmvvI4MT341PBAbXvd2
	 pKBeVLxrAc4if7x0jJ0Vdevg3hPbUMVfCJGh5Vre2jzuBlvrDBCHjqmH2dRrf+0RmtSZp
	 orvWSCZdKrfYWp3jSRWFopRYthdFy9F3w+QkccsisEO9PuV1u/5zVl3aJ2ewmkDD7ozLl
	 ENFvN1QljjxRZqrGDPtYmO3jbWENGbc3Ikin+gL5yRQ+rUvYA+8sZaAE/guULOUNV/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288565;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vBxoHD2ePkXghv10Lqt5W60mTrZUzW/8gUvST0K3ErY=;
	b=FAnUHBEKDwGiEibLsLIV5yWe/Uh3aHCVEhlH9gt8ZzZIkt5qD078rNVME7H5P+hFA+5K
	 N0juwRfHpfsEr/UKZbTzLa1dpmS7ABV7uLKcat/97d1c9FVvNwJC5/su8ZwSxmtxiC0Dg
	 f8VrqL8fztYTTyHIhsrGxGI9JlCBmxlqLa1Vrf8o+vkK18C5e5hTlKyc0ZhVTYmLJ5O89
	 5RsBEMwZ6k3czWyDEsdHX98nM/l7IofVG+X+tAd81H0emescCD9xSvR4cTlB3ZReoLphb
	 FavKLHMpR7F10uk6NX9HkixFLCGcwqBroM9pkX6kVAfpOFIJ3XDkHcq4uGj/sklqwqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WYEFPFIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.18
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010018.outbound.protection.outlook.com [52.103.2.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A880B606A32D
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A880B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WYEFPFIm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g1Ng8EToQYaPp2I6OtjYexRgmB68xPg74wEKk/sewxNBXHO3tFK2YzZoD5RFta9tPI8uyfa4C0l9OsNFYVkj+z8tirIIQsByQem/9NsDmh4wo2gsVu/691+gaUTfACn4961IW0vvBp/lNutR/7I1mAyUtSF/ynvqNguhYgeYvhVfOw+thddUZzI85twbuZ9yOCzx03W+8OzPEMX6ExQG6ZlnCdjvQYXeNpssKEo+QEF/c/gl+qmZmUAfUSPB7PeTCLLQ6XKt18CQ2lkZ+BEeRnp8JxVYuUmbP1SVyb8kA/gNv7n78zO7+k1eg/zfMVrvUklgWHX9a5wIqMMYUBkIjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=vBxoHD2ePkXghv10Lqt5W60mTrZUzW/8gUvST0K3ErY=;
 b=YFyfC+3gCz86TuKQBwNdTwHEbonArkpnYWUpdgAJH/eZCsWeIyBBWa6hCGx5PsqSN12YFJSKUGNw2gx/+vZgRnhsqFmTZB8iIxQVbtF9i9Np87a8CFa174F3bbglbZOCKSF47uxuVF9ckKQx83oTW2EoXYDTQaZPSjVI6Xn4F3iy+dxxXZ6OX5IDIr/vg8aGRUu3aI3BMSgopuNr9UEOLOMjcVwQ1tzKJHK6VoFk4WyCOccsFeLuvYgCh1w1aRZVN8+3U8K1hMvSVb+KTh7w/hd/tVRb5ucgN/+S3lE8cWN/E7qkLUbzWTIY2LX05MWp1MnDnzPc+4vmsvs7d6+7mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vBxoHD2ePkXghv10Lqt5W60mTrZUzW/8gUvST0K3ErY=;
 b=WYEFPFIm/KPnqzX4L1Y2YHKoV6Y3GEPTyww5WqgNeDX6So+ZkqxKWPYnhNOlH3+eEHwWTvSGJbg0TuX1g+4LoY6v95g4a562EzKZ8DKE6jIRhXcQsggQGwcRZOTX8lu0IeJ9TugtJbocMrZBiu5IQ3UVrdEyfq6dHSCJmb1sKDqcEJcnnBiCUOHGu5KI3gORX7gJpbe3T4B+x2lRdWCUxZbio37ebdAgNnch6f+rM1IVF6F9PVLyg8svwWkuRsSzEAAs6/ogIXubb5HDaDmyFQQ92Ji/r9VdgI68JtZ2I27xlkcMFypa0lobXSn01hsVYYs9BjHAoW5W2Oz78+JRyg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH7PR05MB9755.namprd05.prod.outlook.com (2603:10b6:510:275::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:02:41 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:02:41 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>
Subject: [PATCH v2 0/3] dm zoned: fix the validation of the superblocks
Thread-Topic: [PATCH v2 0/3] dm zoned: fix the validation of the superblocks
Thread-Index: AQHdgwUNFS7HJp/0MEGfW5CEFuA89w==
Date: Thu, 3 Dec 2026 09:02:41 +0000
Message-ID: <20261203090240.1180833-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH7PR05MB9755:EE_
x-ms-office365-filtering-correlation-id: 8b86ea0f-d1ef-4106-f0d2-08df511c3001
x-ms-exchange-slblob-mailprops:
 a+H6FLLcF3oArmUeIqZHaFYD1WEyA+lan48jqxYovF8X/YhvRTuTY1hXw0Z6rWmmCtnt2FQCfd5hm6uggmlB2fPltIWpw2r3SXzj7s12x+jvxp4uI0l542/+BqN5bfBQupaGHGMgbbY1cRfueYApUyr3CssgH3xNJqR8LDKtqjVb1CWefRucdu1yS47pIxts9UcTk6p0sarcRTOXxWqgTWtEPw99ccr+E0cukIpnptz03jb4u8u9XfZWKq04OtyCNDjaNPDUb63Zoa41jFAHyKu38wIfBfs505j34GLC0Y7LK4rzO/dCp0UonR3sMHf0IPm4d49fCz7d5TmPE/Id48toelqiHmei6rADaFw8biNIZ6EAI78dMNSrs7eVv8D6Kly+mVRKnAssQo0YTJvJggpo3JKWpM9qkZu0S4rKe+8MIvx4Udjeesrqywo4e6o8PmNmmrKheNEDDsmJ4DGeoqAaip0vmeh7ig0GLDWFZ/2igf9ZEze6qORcXjpTp/07ebhe2Pz5O35UPGQTdtmCG2lKnn6SoT92JzKRmSnxAJzrfSXvOs1D1xj/UAPziO92paNlN5oag2QXYkmdW7rDTWRySVmjrTGB3CiN5WdS+jKLvtukzbVX92wFcFg5m7+5Q/J8mXXF7txkI3bfvfwEbg3PYsY9iGRNeMwzs0SZj+yE1cevez8qkZkpqyxgTOyhHEFJlzLNDNZlaUUXl0OFFu4/ASJ2rcuevtXP2IK+WXo9eWa1zBlO+p58FxGNiG15YjnRhvtudAARU4fsBzVLkmSuSOTaANM69g63UAcYt89gbTi9EWk2QTSqF5n7wbBz
x-microsoft-antispam:
 BCL:0;ARA:14566002|5062599005|24121999003|8062599012|8060799015|38102599003|4140399003|51005399006|41001999006|25010399006|22091999003|19110799012|15080799012|12121999013|31061999003|24021099003|3412199025|440099028|4302099013|102099032|1602099012|10035399007|26121999007|40105399003|30101999006|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?k+gbAJMq7Vo1D1PbXWuw3GRbpF9yVk8ueuZuzCx5PiZVzDdKW2vvNSP41g?=
 =?iso-8859-1?Q?YmG+XqGL5EykNPRnzGc5pwzXqcaDkexx7tUKHZ9F8974F6Of7JNXWGIaYL?=
 =?iso-8859-1?Q?sVSV3nxAta0ns6x+ROi0hAGE4WXmGjQL5tjrZyO661001isB4Z0p/unuRs?=
 =?iso-8859-1?Q?8JaP7N4i6yyuh8D0T7APzL0+h0vvqZsoRoiFpKgyHYItWuZzj/qy/5i/ym?=
 =?iso-8859-1?Q?iBQ7dGsYpwUPbn8LI7pXrwsd47SFsIYG5EtKIewLKThDzfXNRaUVh8CB2m?=
 =?iso-8859-1?Q?6VpPbuy4OhcyB0/92LHlChxs3tbidVloYC8ILCQjsat9dZ4RuYDOkP8jem?=
 =?iso-8859-1?Q?hhDS54e70/6y9R7jTYyUlKu3U4EmbFIbJ0xkVVU3pFkh3wEIiBHn5Jo6pm?=
 =?iso-8859-1?Q?rTA0Y70zMIL1l8ExZ++6YLPWfQCf/S5YYG5ySlz/G7ZEtaRIIykkhHWeUG?=
 =?iso-8859-1?Q?rPfjwOfOK24wjQOmhKVaR/YSRLW/Xg/Uo1r0/JDKGWlSWSuAkNx47xGDiw?=
 =?iso-8859-1?Q?D3Y2uRS2twy2w7trQYAOt9141MJeAF10mWLp/Xfpcpoi9XavKrI/Jn8HKW?=
 =?iso-8859-1?Q?vPimgAgokp++MAf+WfmAvYPWvT3FRnwCQTsiCQUy2rqsq4PRopZYlNu5kN?=
 =?iso-8859-1?Q?1BckWGs/+Y2Nj+9NneuekEulmHiM4y6TNF+2Th9+OawJXSNHKfrWt53vqr?=
 =?iso-8859-1?Q?k8W8QN2HC6i7GLuHxQ424rOW1XYhY76nY+tccshl0IfUKOcnGqDmg3ufOZ?=
 =?iso-8859-1?Q?fzvFgLa1JOYdkWigzPM+7IG/B/YDuuUhcAX7U/4h68QvdriKD/woOESZJe?=
 =?iso-8859-1?Q?2LzMahvKV6hFK2AoJbRJVYdxVuwfimvBT/gsiAoZs6Hc6HvlluMH0iCg/n?=
 =?iso-8859-1?Q?gagZdfjYNXub9mlWtr/PkJ9dNNkcx/Gw0OArScRnf9w6y1rlKISq2YcwDZ?=
 =?iso-8859-1?Q?N1hk3nfrF6lpBg27/L4V0TU3ALbyscaMg5p1V/yxlZ7QvWDytcFwHV5rRy?=
 =?iso-8859-1?Q?9xzgrBXG92/bdPVe4xQGdpo5FjYkHXTHz+FiHUEudQvzzSErVaiaPz9zK2?=
 =?iso-8859-1?Q?caNGe7W+zcOK+vuGpNp5loTjCvYHFniGnvsCE/fsdweidpSfaOySpZURZh?=
 =?iso-8859-1?Q?P0sufJkVbgGY77yxVWSc5yb9lZuMYOTovVLjDFAAJqdw+LTlFo1/BwN0dM?=
 =?iso-8859-1?Q?Ge/5suhSxSeXFyYzShWdfEPTH6/Scv294IAbkcf7KdRDi1WiMMS2aRxEr+?=
 =?iso-8859-1?Q?+9MyUijcZzCUw2G1jFi4VaPfGMbtv7mIx4HGdlqmISy6XAn6SzfYrp1N1J?=
 =?iso-8859-1?Q?u8Nn?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?zYtwtnHf5pUox9JJNxZaUZr3lhcA12Zd4BY/qOSFzd3XxSY7gzIA2Z6M6Z?=
 =?iso-8859-1?Q?Q/HnRWFrBGDuIruBt3OG/z7p4RZUkSQTq2o0r/iLymMA7w7yJBVgnc1nX4?=
 =?iso-8859-1?Q?dOjuvStsepcRoJGSYqXpzLacKAQan7QesAi1KcNn6CiZHKJOBRlhhYiK5V?=
 =?iso-8859-1?Q?8zwYr/EfnXylqh7U/rEZGvoNHgp++0a7v8ejA48IqxTxxcPRojclS8Pw5J?=
 =?iso-8859-1?Q?lj+rx+zicnENck88lTj4miKVIkTEe4xlk2bqcokr1vYSkEDt8C15rkT1BI?=
 =?iso-8859-1?Q?U0dgPHheNTTMCDiz+/AOuEMWWMfJfzGYiBVo4QeEOYC5GYIwjff8trnCZ4?=
 =?iso-8859-1?Q?zw2TKfiiO1WpFDH3fzrWuxqovcvRuM0//qa7c7BClfCSZ0qtMQb6ocdU/V?=
 =?iso-8859-1?Q?xo30di5NGfVXV516i7lo+QX+YxkfkUNty+DL7OSoCipnvgNUsOoFGT1PCy?=
 =?iso-8859-1?Q?JNpRYdrsAK4iUOHhTHIlcWRqTGNFUCeBg1DDXtyycADScjQ+uFgesGpYZX?=
 =?iso-8859-1?Q?EPy6Qt5jeabyvBsuszp8cVafkgxyW7XM4H2n/270b0Y2Ednxqei5BT3J8D?=
 =?iso-8859-1?Q?a6pdSJwIlY8MlZWG48w41/2eQxwEkVeUWSiCu52XeoiJmkOMwlZyWmWJzb?=
 =?iso-8859-1?Q?S1vq9Yj5IDh4POnC/y+2zxln+TZX+YRGjhgzQYt3w6n0GqAp6cL87pItbO?=
 =?iso-8859-1?Q?7dfcexTIDO4UI30kFYrqyGJFhXjkDtZgKARARv1+dcmD4CAM8ySH2SVeke?=
 =?iso-8859-1?Q?7wzmT8yWgzrU402yz1xE/BrLGC83X4A1SnIa1+VM5P4krgCy1kSIi5HE50?=
 =?iso-8859-1?Q?kkF3u8G35daEytuXWJ/mnISGFicoIIbFccPBGtOoLadvtOlc16xkIO2o7o?=
 =?iso-8859-1?Q?pU5eZYSYtuy1R09GUw+sEJFlFSiAXXjlUlDr9tFxrLb8LBkeKj45AWk/g9?=
 =?iso-8859-1?Q?dl9jJLD8a7zFzBZInt6rufpJnyXarqj7K/xl3UPtGOrBah1Xmpty3l4UFJ?=
 =?iso-8859-1?Q?swY0tM3aJ5pRduP5BapkZjrAVQkyjJeMkhRe+YVnM3eer+u13O9fnWGfZ0?=
 =?iso-8859-1?Q?9M5KFFXhj17hFd5yNd93pusIQRRv+ru789+/D9omCD/WLkQx41KMan9Djg?=
 =?iso-8859-1?Q?QNIXl7DejT/kkNmokrBpKZhFkNY+2voDXYdjL0edNC+wXnM1GWzcMQ51lw?=
 =?iso-8859-1?Q?C7Xu4gFldYjeqDHna+dfJ3MJDTSqA3gQHIyab+vUxxYfB7+1V3YtsJ6cS6?=
 =?iso-8859-1?Q?uj7nHCKpHeNnu20pR8l8WkQmO5Bg3OAtyYdf1IeFjfwnOH3A7ixjk7W1ze?=
 =?iso-8859-1?Q?74O6hWsvZWvUg1jXGkQfrQIwwLs3QxzIHRx8oceHyMy2ia95FRcMJCva/I?=
 =?iso-8859-1?Q?4gAJxa7WlwTKSQwpuOCO/t8efI9CWlb8TxQTh5wHiI1Hpf+7GPNvaDZ0vk?=
 =?iso-8859-1?Q?BFZJ2jO1TjCOADJp?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b86ea0f-d1ef-4106-f0d2-08df511c3001
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:02:41.5916
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9755

Patch 1 fixes dmz_check_sb() changing the metadata version, UUIDs and=0A=
label before it knows that the superblock is valid.  An invalid=0A=
secondary superblock can thereby make the volume unusable.=0A=
=0A=
Patch 2 adds the missing checks of the metadata layout.  Without them, a=0A=
superblock with inconsistent sizes can result in an out-of-bounds write=0A=
when the table is loaded, and in metadata being written over data.=0A=
=0A=
Patch 3 fixes a crash if the label is not NUL-terminated.=0A=
=0A=
Tested with KASAN on null_blk devices, including fault injection, a=0A=
32-bit kernel, and volumes formatted with all dmzadm releases.  All of=0A=
these problems were reproduced without the series and are gone with it.=0A=
=0A=
Changes in v2:=0A=
- Patch 3: the code is unchanged.  Fix the commit message: dmzadm 2.0.0=0A=
  to 2.1.3 do create labels that are not NUL-terminated (Damien).=0A=
- Add Damien's Reviewed-by to patches 1 and 2.=0A=
=0A=
v1: https://lore.kernel.org/dm-devel/20261201105558.117053-1-x-professor@ou=
tlook.com/=0A=
=0A=
Yingjie Wang (3):=0A=
  dm zoned: do not update metadata state from an invalid superblock=0A=
  dm zoned: validate the metadata layout in the superblock=0A=
  dm zoned: handle labels that are not NUL-terminated=0A=
=0A=
 drivers/md/dm-zoned-metadata.c | 64 ++++++++++++++++++++++++----------=0A=
 1 file changed, 45 insertions(+), 19 deletions(-)=0A=
=0A=
=0A=
base-commit: 2ee78e96ca1894cbfe00eff1e4ff24a93215337f=0A=
-- =0A=
2.43.0=0A=
=0A=
