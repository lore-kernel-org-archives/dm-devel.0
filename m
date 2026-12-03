Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288573;
	b=cuL/ocdEqtUY3CUPB5UuMuXmM4eAV6p6dpYakKcupNEHrnesikwvNwdkq6X9aogZuqE6
	 aJjYemlxSg1Uz/VQmm+XqZjlgKIXMkJTgaV3x4ccvx9lriKEcjxB1jJefo0w2ch0iWohR
	 8mIX7EUjpJHLdwJX/qJTivvn1Xq/Nc5AGVFBlnRuMLH0UmNfTQwSjnq3mpNgfNyZxLD/s
	 DMvVlBB+m5ydy7yMe+KidPO/OqgoIB3koXVFN74zWDSrGHnmvXJZW7jjDHt1EN/xr11L8
	 C/jf9LAhhon1YYSYTJW6C7/HSv4L5fUYpgAYB1S8ECJuIDn0GzajDs2t7hMDWHsxzZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288573;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=bbR4m5kEWvFZVdZbRiPVunXmk1wigyB75OM90CvifQI=;
	b=mm9dURhGVYV67oV49Z2I1j7d+JN+QNgU8+V1KJoaza8hp4d4TN7IFRm2IyyJwABSuFPk
	 cZbL+17ceA44YbH3o2Zm91hfl02+G3xPFrgk8qYHOyj/f7NbCUDLxpGdu+JLHYiSAzViq
	 RLeqNNK67JE0dGhKy87/2Ba+eVydXqdlwPvs1m+4N3568hPlhYLyYdzvz+QR8zWz3Yz1c
	 WAZ2ORjeCGDXYEB5q4PsuyIadmkYNC/c+UpxKoWGsYHoFjvb7RCtiD5hfNLfTB8OIO8+O
	 8ar2w5ytD7tIU7TN6XIzWa3agQ0rxlKjALW3KhrbpSe6uZfWI381X8kBymcd2+1SniQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DFTmbNeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.70
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012070.outbound.protection.outlook.com [52.103.14.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADA9606A330
	for <dm-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADA9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DFTmbNeL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWzDEHh5dxfVwOrBj4/TNvaGvbeg8V/HXT5MHiNmEnjCnTJzyf0lK6t6PbNf86TuIBe07iZ7vXxYpofpLpIA3vhZCugsTUNkg+rVeRTzHm0NQg9UQZcvhLV+XRQ94BOAn3bxdjUNdueejS270OTdEOb9YYQQefPSZU0WudUQe+tgt0tXlVfNKtL5xCgZen81tjYNW4TkXxZ6Sgg3Hbm4GXsxXGU4JJy58KOkYhR6CnVPiyhPjQ98km2TV9p/ym0UdmNahrQE1tBFFLCVXt6ckr5jDyJhpd9f/ze4wqZ/PI/8sKsEVQuHHNAl/fxf7ua5qSmbrlSfBZA5L1x3+cuscg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=bbR4m5kEWvFZVdZbRiPVunXmk1wigyB75OM90CvifQI=;
 b=vGlDM6iQ5XFLMbopHm/lgSkkZxJ1Hxn6M+gUINwrzjcB8/nt+EtWD1BVfJ7U8NifQ9vtmXn2oUlcx6YrJO5O7a+0ctkmypoeTv3mj6+1XhFdgDduj11fXkWbEa4azsQtGsHokwtLBa8ZGabvfHmbFVY1p2uIjzANd4xYvXevmXLz9OLgn2VYgiowQLFzFcNwV7BUhLgw6RYrZ3WW6TAoSUzULL7sUsadx/Dz5qvsbacY5y/n+CPIU6q9WXoVhdoQzujEqA+Tm+r+y2x9fMBznFPz00voIMVOPLyqp5PfXy6+fmBv8Y7pzwg/61pVnMXRhfT9P0RjzieL+r4nrbz63g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bbR4m5kEWvFZVdZbRiPVunXmk1wigyB75OM90CvifQI=;
 b=DFTmbNeLRrxTWmWkeAs0Cn8QbDrvWEq6tWknNrApOPqew2t2mOq3Z2D6v2Y00zOS1R8Twx1M/V8bZRWd6/Q8W5MwNROitM285dcqgAStN/TwCEr+tmQ8URxSSu7gE7FP9gEbadsxOjs+uMtsoNon0ec54AIG+tQNyt+bnnaZh1V4ru6O/5lnSr6v1r1Hor1hwPtZwACTwEydtf15sHl+fpYBDvLOQ3+yrEF3HDOC1Vydeaapdm1cpA5X2DBbe8Q7PNLmE0a7rKUOFoAzD3kwhc2R9diixUX3eSgxfpw9lHCn5LrX8ZMG1v1wx/n7BGuu0P6++MI4DIrVz7+NsEI6oA==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH7PR05MB9755.namprd05.prod.outlook.com (2603:10b6:510:275::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:02:50 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:02:50 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v2 1/3] dm zoned: do not update metadata state from an invalid
 superblock
Thread-Topic: [PATCH v2 1/3] dm zoned: do not update metadata state from an
 invalid superblock
Thread-Index: AQHdgwUSuZvRnqoxCkadTpkJWMTrqg==
Date: Thu, 3 Dec 2026 09:02:50 +0000
Message-ID: <20261203090248.1180909-1-x-professor@outlook.com>
References: <20261203090240.1180833-1-x-professor@outlook.com>
In-Reply-To: <20261203090240.1180833-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH7PR05MB9755:EE_
x-ms-office365-filtering-correlation-id: d76876fd-b289-4efe-c24e-08df511c3519
x-ms-exchange-slblob-mailprops:
 9IecXKUgicApcBHgIkF1u3SRiU/lhwt0I6jw1sC0W6wygsW8WwThPfpNx/m9RXmBpjAUaF1iRYSyTR2H0dmC9H6BdGknQsYvf7xiIdMrz79evFSBO61wgKM5HBYALHDTG6g5ax8O8Sf59fbio46ZR+gAX/1OUBSOfCqn2aXf/uILO/dMPHnQ4hHOUvpVwFVa5iGTQFeF/4CzXM4c0mJaO2UIZwR/EglymplqT5MWqnJd2zExF9ORZX02PRu+k1wNLOE4iK0LGQAukV+bhJ7C79h5F15Ji8fqMwlgmDxEJlgIJoOra+sG1dMuZIZCyMq4F7gkiRHwypgTjZ2sq8FAo738oFL1Sx4CM8Tlql/O23qR4lTkHQDUnKiU0Mm8aPMz86r9fUgU7OYFsVpfLTEGjwO8zC0/CZVa5ipWeZXyjsixjebtE6kwH0U9va2wOxN8x8ffGyFkuk5SmkjrU4IbRESGCqX/veH/uaL0f9zttMmY8wkYn4b2BJmSgv/viwsHyt8JR5ju/i5dOBA9Q+vFe+2JCg7O7dRdkZNLr+45XEN5ygM+MGX370qlW1cMdbhjdSylzapinEXzIiU6KT9l4kVKeM5rKRDz0t6VPIjPfFeZTyEfOwHHuWINx2MJG55RxJl3YzvRxPqsufYK074/azpmp+fmjh9dN+lJ2tzkry1zwVCMjQOPCu9/AEK9kASe6gZjXwDWguF5uBRnyhbRzGr3MUnHTmEhK3pWOmlIgA/KGl6jeVZXrg==
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|8062599012|8060799015|38102599003|4140399003|51005399006|41001999006|25010399006|22091999003|21061999006|19110799012|15080799012|12121999013|31061999003|24021099003|3412199025|440099028|102099032|26121999007|40105399003|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?mmStywe9LO7FmY9sg/zNq+eC2V8X/1oNBWLIOu26q6cnyeIMQTRZ7KRyuf?=
 =?iso-8859-1?Q?0Eysa06B9J+eiVw7kON0d8XTgMkR3B5/okHzT+UQoEjuO6tTyjq13PlMnk?=
 =?iso-8859-1?Q?okiOn6fSfY7LZ6BrDuukp/SvsRax0j59dkDhb+E46GFou1GJW2rujLWoCP?=
 =?iso-8859-1?Q?Y0oyRiof+2huTXWelp4z3Oht2dzzOwxP9nS7ODR2hVDVOarwx7HhYvmy0H?=
 =?iso-8859-1?Q?pA425ImRKmd0Yg0muOf9it8mol2bvf+rOCdHMcGvWftLjqIubqmp3MMz8g?=
 =?iso-8859-1?Q?2oZ3hiEzpTe58fZmiLmOg4+qfHyjk+X7udAOdT2Dazumd9iHw2+Voxu55U?=
 =?iso-8859-1?Q?7MCvtSxpZEefYbGu7Jr3eB98KTe7Nr7KlftUWnJfxq5dzUFDd9Bm23cPN7?=
 =?iso-8859-1?Q?69PzglZ98DICoiW37dajO/qhMDkb2AHqyIGNxUhtNJExzLkJvKXQDpmyd2?=
 =?iso-8859-1?Q?93LBJodrYTqKaGEpQ0kHIBIJLVdN2WEwUL9wIMw0bmVlM3J+0gsMIo/g1b?=
 =?iso-8859-1?Q?0Zbvh8gRdoFB0qhRZXNQAN9uxe5wP0IakusRud95r2d95j0FZUbGH9YP+K?=
 =?iso-8859-1?Q?/i9C2kNHI/DMpi1BD3LZPmGnXShVM2sSGw4g76iOc9Hh0ca8U0jEb3XvKw?=
 =?iso-8859-1?Q?PJaMo1fi1BVADl0dtR3Zb36itRKm5WzeEKoWglkuL+m4zj+6nFa2vOyl57?=
 =?iso-8859-1?Q?pDg/x5mGtwApX5nZYWW/wldijwifBLl2WILvJWC2JfExW/PyN6ELkw4pdg?=
 =?iso-8859-1?Q?DA9bLi1VETiFODuBJZkDQJQsHhTUwAyGEu2evKHVNQTaB4+egAe6L4jy13?=
 =?iso-8859-1?Q?JCBSXX9nElGVyMMgXhE5ESALa++d1eirbN2Kf1mfRbTSdiTmq8sMstvmbT?=
 =?iso-8859-1?Q?nVFmXd85Es+kpgs1GzfdjxmgUhxKsFT9uX9CDWNfmb0xlC2ZXAYkmF94cl?=
 =?iso-8859-1?Q?dKzNKw0Zh+92C+reV7yo5UdpMRwr6vVAUeqiMNKZTIqErtDlxxHQ9vZQzm?=
 =?iso-8859-1?Q?a6qFulOXmhvk6+SBANW/xRCqEM1di3l8v6Ma9/VGFSXmDWPaDTiaWBrv6f?=
 =?iso-8859-1?Q?ig/1v5hk2ihcqwJTFjY+NFficMztqTcc6HkjKudBBWOxRwFetf2mHrjyt/?=
 =?iso-8859-1?Q?GP5xDjDB0V3EgbVq8BPq+Pj8pY+9WV7gSDyzVXvgFL2pvIzqqk+qxjg6Ok?=
 =?iso-8859-1?Q?uSKpgXJPeB8SoUb0/NN6Vn/PWRxI0kbWKio41oPPSK/ri67QMUyJJ80L?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Yt851JNkyln6kriDVw1qJ9I+ttIgW0foZazR+FWNJAxyVWqtOST2TU1WeN?=
 =?iso-8859-1?Q?Vuw04kX9dvSQ+n+YXiIKjon2BFhDqG3l42sXY08o/r9GZNx40Ikcy+fU0K?=
 =?iso-8859-1?Q?qp5Yc3AJ4/gMIzNgc1KBzRqbhb51DJgDjenedksxlkYSfuy841bNPKFBs/?=
 =?iso-8859-1?Q?Ks99RK/9O4SXsqCb9mLMra79GZ8szCMslS09D/wdg24WycWqJaO52seARY?=
 =?iso-8859-1?Q?ZccqNbm7N6aW0ssTD8aYuIg77V+CI+kMhYTQzEEQjkDvHdW7iluo0OwTFd?=
 =?iso-8859-1?Q?MERfAT1RUsZX+nYJJZi4Yf0EpHrnCNa6HY0niEpQUu0VprILOCer9xOYfL?=
 =?iso-8859-1?Q?Cuy8K6NiKEX0rhn8kH0P10ahQTBbBfLf71Ss3A0qkPFd4GsMeapNPtaJ+u?=
 =?iso-8859-1?Q?rAwa5Vg2+vnSJSaObJhzJxXJrpYFUrn0qKlwkk/pKa1Kqp3GVjA+5MBjTN?=
 =?iso-8859-1?Q?VEzRMz0mHfMSW8zBWLTDlU1v+7J9LC+xBn8wSgWZnLKstNGGkghgKqN3YK?=
 =?iso-8859-1?Q?rKQtMFNvveZtQijEAiwVYFZuAgEYLl6cJUoCRu+/BJF+8PgHbsStJ+Qbfu?=
 =?iso-8859-1?Q?pXv0UVyOC1nnYbC0sfCqEJrGTuXmDXmuX4F9w0HhKncRzvqc4XoLzGVESD?=
 =?iso-8859-1?Q?K/IHQdvSYYax0m9UIZr0ZRyC88RIHtPY7/WZ18qQfDm6CuEwYFY0sBN4WV?=
 =?iso-8859-1?Q?cjIfPM6W6XERawzfwe8WYrWVO9QNGwqLOg5+BQKK81JUkHp1QmMVcJeXfd?=
 =?iso-8859-1?Q?HeCRM2X5tafusdi8rHpqQuGTbFKHuXA5D1Jn9vroVP0IQq542S6nG4QOnT?=
 =?iso-8859-1?Q?3JBNPfoFIfwQkY07DjOFl9ldEk7kyWg+KG+0rX9xTSL+RIn8fNp/xp2cvc?=
 =?iso-8859-1?Q?1QhDXgubGuXdx6CWfx3LEh7+Q2qrI5pjg7cDZ7U8a5H+p0E3SGU/Dui0FS?=
 =?iso-8859-1?Q?8VP/KyLRpUS2c1dt6Nq8ACq45ncq/DKFxk897+L1utWHBRWBdgHDHN2MEA?=
 =?iso-8859-1?Q?Wt8x+xWGc4jcXc9q5YhPfTiukV8vVQm+gXiled54jHyroOh+/P8OiQxKZm?=
 =?iso-8859-1?Q?N9or/xcdyLsTW7BSt17WFt/kaDF1G5ntM/VU/y4PE2r6GafGHj5/Vni7m/?=
 =?iso-8859-1?Q?QI7zOpgcnGLOanZFWOXnrgeYT0PHzZ95p5f7GTigxZTj3tNJkKzSwF0ftE?=
 =?iso-8859-1?Q?TXOo4iU+mOzyPyB+FPCdgNbMYbnbdKVsdedpaw359B1leW8SXojAuNopOk?=
 =?iso-8859-1?Q?9T/BSgms8iq7MU6fk6JUJZek3Mv3wuMTuEYtYIqlUNhAlSILC78F7hEJFu?=
 =?iso-8859-1?Q?fA/ZUv8KhCuIH0zQwoDf4AFLU34rWnQvsD/cbmwXMtzk5VpgjE3EzcTLqO?=
 =?iso-8859-1?Q?kVNVrrfE670yWELxge6kREbgFfH+/cg6UDKH6mGxfEa/CN7BvAJKM1fhkI?=
 =?iso-8859-1?Q?v0PzxGTL97CH1biQ?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d76876fd-b289-4efe-c24e-08df511c3519
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:02:50.1156
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9755

dmz_check_sb() stores the version, UUIDs and label of a superblock=0A=
before it has finished validating it.  If the superblock is then=0A=
rejected, zmd and the device are left with the values it contained.=0A=
=0A=
If the secondary superblock is invalid, it is recovered from the primary=0A=
one using these values, and the next metadata flush writes them to the=0A=
primary superblock, too.  For example:=0A=
=0A=
 - If the secondary superblock has a bad checksum and a version of 1,=0A=
   both superblocks become version 1, and the tertiary superblocks are=0A=
   not checked anymore.=0A=
=0A=
 - If it has no device UUID, the device UUID is cleared in both=0A=
   superblocks.  Both are invalid then, and the table cannot be loaded=0A=
   anymore.=0A=
=0A=
Conversely, if the primary superblock is rejected after its UUID and=0A=
label were stored, a valid secondary superblock is rejected, too, if=0A=
these are different, and the volume is not recovered.=0A=
=0A=
Use local variables during validation and only update zmd and the=0A=
device once the superblock is known to be valid.=0A=
=0A=
Fixes: bd5c40313a14 ("dm zoned: metadata version 2")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>=0A=
---=0A=
 drivers/md/dm-zoned-metadata.c | 38 ++++++++++++++++++++--------------=0A=
 1 file changed, 22 insertions(+), 16 deletions(-)=0A=
=0A=
diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.=
c=0A=
index 687573bbc091..a6b8372010d8 100644=0A=
--- a/drivers/md/dm-zoned-metadata.c=0A=
+++ b/drivers/md/dm-zoned-metadata.c=0A=
@@ -975,7 +975,7 @@ static int dmz_check_sb(struct dmz_metadata *zmd, struc=
t dmz_sb *dsb,=0A=
 	struct dmz_super *sb =3D dsb->sb;=0A=
 	struct dmz_dev *dev =3D dsb->dev;=0A=
 	unsigned int nr_meta_zones, nr_data_zones, i;=0A=
-	u32 crc, stored_crc;=0A=
+	u32 crc, stored_crc, version;=0A=
 	u64 gen, sb_block;=0A=
 =0A=
 	if (le32_to_cpu(sb->magic) !=3D DMZ_MAGIC) {=0A=
@@ -984,13 +984,13 @@ static int dmz_check_sb(struct dmz_metadata *zmd, str=
uct dmz_sb *dsb,=0A=
 		return -ENXIO;=0A=
 	}=0A=
 =0A=
-	zmd->sb_version =3D le32_to_cpu(sb->version);=0A=
-	if (zmd->sb_version > DMZ_META_VER) {=0A=
+	version =3D le32_to_cpu(sb->version);=0A=
+	if (version > DMZ_META_VER) {=0A=
 		dmz_dev_err(dev, "Invalid meta version (needed %d, got %d)",=0A=
-			    DMZ_META_VER, zmd->sb_version);=0A=
+			    DMZ_META_VER, version);=0A=
 		return -EINVAL;=0A=
 	}=0A=
-	if (zmd->sb_version < 2 && tertiary) {=0A=
+	if (version < 2 && tertiary) {=0A=
 		dmz_dev_err(dev, "Tertiary superblocks are not supported");=0A=
 		return -EINVAL;=0A=
 	}=0A=
@@ -1011,29 +1011,27 @@ static int dmz_check_sb(struct dmz_metadata *zmd, s=
truct dmz_sb *dsb,=0A=
 			    sb_block, (u64)dsb->zone->id << zmd->zone_nr_blocks_shift);=0A=
 		return -EINVAL;=0A=
 	}=0A=
-	if (zmd->sb_version > 1) {=0A=
-		uuid_t sb_uuid;=0A=
+	if (version > 1) {=0A=
+		uuid_t sb_uuid, dev_uuid;=0A=
 =0A=
 		import_uuid(&sb_uuid, sb->dmz_uuid);=0A=
 		if (uuid_is_null(&sb_uuid)) {=0A=
 			dmz_dev_err(dev, "NULL DM-Zoned uuid");=0A=
 			return -ENXIO;=0A=
-		} else if (uuid_is_null(&zmd->uuid)) {=0A=
-			uuid_copy(&zmd->uuid, &sb_uuid);=0A=
-		} else if (!uuid_equal(&zmd->uuid, &sb_uuid)) {=0A=
+		} else if (!uuid_is_null(&zmd->uuid) &&=0A=
+			   !uuid_equal(&zmd->uuid, &sb_uuid)) {=0A=
 			dmz_dev_err(dev, "mismatching DM-Zoned uuid, is %pUl expected %pUl",=0A=
 				    &sb_uuid, &zmd->uuid);=0A=
 			return -ENXIO;=0A=
 		}=0A=
-		if (!strlen(zmd->label))=0A=
-			memcpy(zmd->label, sb->dmz_label, BDEVNAME_SIZE);=0A=
-		else if (memcmp(zmd->label, sb->dmz_label, BDEVNAME_SIZE)) {=0A=
+		if (strlen(zmd->label) &&=0A=
+		    memcmp(zmd->label, sb->dmz_label, BDEVNAME_SIZE)) {=0A=
 			dmz_dev_err(dev, "mismatching DM-Zoned label, is %s expected %s",=0A=
 				    sb->dmz_label, zmd->label);=0A=
 			return -ENXIO;=0A=
 		}=0A=
-		import_uuid(&dev->uuid, sb->dev_uuid);=0A=
-		if (uuid_is_null(&dev->uuid)) {=0A=
+		import_uuid(&dev_uuid, sb->dev_uuid);=0A=
+		if (uuid_is_null(&dev_uuid)) {=0A=
 			dmz_dev_err(dev, "NULL device uuid");=0A=
 			return -ENXIO;=0A=
 		}=0A=
@@ -1046,7 +1044,7 @@ static int dmz_check_sb(struct dmz_metadata *zmd, str=
uct dmz_sb *dsb,=0A=
 			if (gen !=3D 0)=0A=
 				dmz_dev_warn(dev, "Invalid generation %llu",=0A=
 					    gen);=0A=
-			return 0;=0A=
+			goto valid;=0A=
 		}=0A=
 	}=0A=
 =0A=
@@ -1103,6 +1101,14 @@ static int dmz_check_sb(struct dmz_metadata *zmd, st=
ruct dmz_sb *dsb,=0A=
 	zmd->nr_meta_zones =3D nr_meta_zones;=0A=
 	zmd->nr_data_zones =3D nr_data_zones;=0A=
 =0A=
+valid:=0A=
+	zmd->sb_version =3D version;=0A=
+	if (version > 1) {=0A=
+		import_uuid(&zmd->uuid, sb->dmz_uuid);=0A=
+		memcpy(zmd->label, sb->dmz_label, BDEVNAME_SIZE);=0A=
+		import_uuid(&dev->uuid, sb->dev_uuid);=0A=
+	}=0A=
+=0A=
 	return 0;=0A=
 }=0A=
 =0A=
-- =0A=
2.43.0=0A=
=0A=
